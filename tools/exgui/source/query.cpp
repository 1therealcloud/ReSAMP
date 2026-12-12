#include "query.h"

#include <QHostAddress>
#include <QHostInfo>
#include <QNetworkDatagram>
#include <QNetworkProxy>

#include "util.h"

namespace {

constexpr int kGtaSaPort = 7777;
constexpr int kMaxPlayers = 1000;
constexpr int kMaxPlayerList = 100;
constexpr int kMaxRules = 30;

quint16 readLE16(const QByteArray& data, int offset)
{
    return quint16(quint8(data[offset])) | (quint16(quint8(data[offset + 1])) << 8);
}

quint32 readLE32(const QByteArray& data, int offset)
{
    return quint32(quint8(data[offset]))
         | (quint32(quint8(data[offset + 1])) << 8)
         | (quint32(quint8(data[offset + 2])) << 16)
         | (quint32(quint8(data[offset + 3])) << 24);
}

bool readString(const QByteArray& data, int& pos, QString& value)
{
    if (pos + 4 > data.size())
        return false;
    const quint32 length = readLE32(data, pos);
    pos += 4;
    if (length > quint32(data.size() - pos))
        return false;
    value = util::decodeBytes(data.mid(pos, int(length)));
    pos += int(length);
    return true;
}

void appendLE16(QByteArray& out, quint16 value)
{
    out.append(char(value & 0xFF));
    out.append(char((value >> 8) & 0xFF));
}

void appendLE32(QByteArray& out, quint32 value)
{
    out.append(char(value & 0xFF));
    out.append(char((value >> 8) & 0xFF));
    out.append(char((value >> 16) & 0xFF));
    out.append(char((value >> 24) & 0xFF));
}

} // namespace

QueryClient::QueryClient(QObject* parent)
    : QObject(parent)
{
    m_clock.start();
    // Server queries are raw UDP and must never be routed through an HTTP/SOCKS
    // proxy; the operating system picks the interface (including TUN devices).
    m_socket.setProxy(QNetworkProxy(QNetworkProxy::NoProxy));
    // The explicit construction disambiguates the overload in Qt 5.15, where
    // QHostAddress::AnyIPv4 converts to both QHostAddress and quint16.
    if (!m_socket.bind(QHostAddress(QHostAddress::AnyIPv4), 0))
        m_socket.bind(QHostAddress(QHostAddress::Any), 0);
    connect(&m_socket, &QUdpSocket::readyRead, this, &QueryClient::onReadyRead);
}

QueryClient::~QueryClient() = default;

void QueryClient::query(const QString& host, int port, quint16 tag,
                        bool ping, bool info, bool players, bool rules)
{
    PendingRequest request;
    request.port = port > 0 && port <= 65535 ? port : kGtaSaPort;
    request.tag = tag != 0 ? tag : quint16(request.port);
    request.ping = ping;
    request.info = info;
    request.players = players;
    request.rules = rules;

    const QString trimmed = host.trimmed();
    if (trimmed.isEmpty())
        return;

    QHostAddress address;
    if (address.setAddress(trimmed) && address.protocol() == QAbstractSocket::IPv4Protocol) {
        const QString ip = address.toString();
        m_resolved.insert(trimmed, ip);
        send(ip, request);
        return;
    }

    const auto cached = m_resolved.constFind(trimmed);
    if (cached != m_resolved.constEnd()) {
        if (!cached.value().isEmpty())
            send(cached.value(), request);
        return;
    }

    m_waiting[trimmed].append(request);
    lookup(trimmed);
}

void QueryClient::query(const QueryTarget& target, bool ping, bool info, bool players, bool rules)
{
    query(target.host, target.port, target.tag, ping, info, players, rules);
}

void QueryClient::lookup(const QString& host)
{
    if (m_lookups.contains(host))
        return;
    m_lookups.insert(host);
    QHostInfo::lookupHost(host, this, [this, host](const QHostInfo& info) {
        m_lookups.remove(host);
        QString ip;
        if (info.error() == QHostInfo::NoError) {
            const auto addresses = info.addresses();
            for (const QHostAddress& address : addresses) {
                if (address.protocol() == QAbstractSocket::IPv4Protocol) {
                    ip = address.toString();
                    break;
                }
            }
        }
        m_resolved.insert(host, ip);
        const QVector<PendingRequest> pending = m_waiting.take(host);
        if (ip.isEmpty())
            return;
        for (const PendingRequest& request : pending)
            send(ip, request);
    });
}

void QueryClient::send(const QString& ip, const PendingRequest& request)
{
    QHostAddress address;
    if (!address.setAddress(ip) || address.protocol() != QAbstractSocket::IPv4Protocol)
        return;

    QByteArray packet("SAMP", 4);
    const quint32 ipv4 = address.toIPv4Address();
    packet.append(char((ipv4 >> 24) & 0xFF));
    packet.append(char((ipv4 >> 16) & 0xFF));
    packet.append(char((ipv4 >> 8) & 0xFF));
    packet.append(char(ipv4 & 0xFF));
    appendLE16(packet, request.tag);

    const auto dispatch = [&](char opcode, const QByteArray& extra) {
        QByteArray body = packet;
        body.append(opcode);
        body.append(extra);
        m_socket.writeDatagram(body, address, quint16(request.port));
    };

    if (request.info)
        dispatch('i', QByteArray());
    if (request.ping) {
        QByteArray extra;
        appendLE32(extra, quint32(m_clock.elapsed()));
        dispatch('p', extra);
    }
    if (request.players)
        dispatch('c', QByteArray());
    if (request.rules)
        dispatch('r', QByteArray());
}

void QueryClient::onReadyRead()
{
    while (m_socket.hasPendingDatagrams()) {
        const QNetworkDatagram datagram = m_socket.receiveDatagram();
        if (!datagram.isValid())
            break;
        processDatagram(datagram.data(), datagram.senderAddress().toString(), datagram.senderPort());
    }
}

void QueryClient::processDatagram(const QByteArray& data, const QString& ip, quint16 sourcePort)
{
    if (data.size() < 11 || data.left(4) != QByteArrayLiteral("SAMP"))
        return;

    const QString embeddedIp = QStringLiteral("%1.%2.%3.%4")
                                   .arg(quint8(data[4]))
                                   .arg(quint8(data[5]))
                                   .arg(quint8(data[6]))
                                   .arg(quint8(data[7]));
    if (embeddedIp != ip)
        return;

    const quint16 tag = readLE16(data, 8);
    int pos = 11;

    switch (data.at(10)) {
    case 'p': {
        if (data.size() != 15)
            return;
        const quint32 stamp = readLE32(data, 11);
        const quint32 now = quint32(m_clock.elapsed());
        QueryResult result;
        result.kind = QueryResult::PingKind;
        result.ip = ip;
        result.sourcePort = sourcePort;
        result.tag = tag;
        result.ping = int(now - stamp); // unsigned subtraction is wrap safe
        emit this->result(result);
        return;
    }
    case 'i': {
        if (pos >= data.size())
            return;
        QueryResult result;
        result.kind = QueryResult::InfoKind;
        result.ip = ip;
        result.sourcePort = sourcePort;
        result.tag = tag;
        result.passworded = quint8(data[pos]) != 0;
        ++pos;
        if (pos + 2 > data.size())
            return;
        result.players = readLE16(data, pos);
        pos += 2;
        if (pos + 2 > data.size())
            return;
        result.maxPlayers = readLE16(data, pos);
        pos += 2;
        result.players = qMin(result.players, kMaxPlayers);
        result.maxPlayers = qMin(result.maxPlayers, kMaxPlayers);
        if (result.players > result.maxPlayers)
            result.players = result.maxPlayers;

        result.hostName = QStringLiteral("-");
        result.mode = QStringLiteral("-");
        result.map = QStringLiteral("-");

        QString value;
        if (readString(data, pos, value) && !value.isEmpty() && value.size() < 64)
            result.hostName = value;
        if (readString(data, pos, value) && !value.isEmpty() && value.size() < 40)
            result.mode = value;
        if (readString(data, pos, value) && !value.isEmpty() && value.size() < 40)
            result.map = value;

        emit this->result(result);
        return;
    }
    case 'c': {
        if (pos + 2 > data.size())
            return;
        int count = readLE16(data, pos);
        pos += 2;
        count = qMin(count, kMaxPlayerList);
        QueryResult result;
        result.kind = QueryResult::PlayersKind;
        result.ip = ip;
        result.sourcePort = sourcePort;
        result.tag = tag;
        result.playerList.reserve(count);
        for (int i = 0; i < count; ++i) {
            if (pos >= data.size())
                break;
            const int length = quint8(data[pos]);
            ++pos;
            if (pos + length + 4 > data.size())
                break;
            PlayerInfo player;
            player.name = util::decodeBytes(data.mid(pos, length));
            pos += length;
            const int score = int(readLE32(data, pos));
            pos += 4;
            player.score = qMin(qMax(score, 0), 1000000);
            result.playerList.append(player);
        }
        result.players = int(result.playerList.size());
        emit this->result(result);
        return;
    }
    case 'r': {
        if (pos + 2 > data.size())
            return;
        int count = readLE16(data, pos);
        pos += 2;
        count = qMin(count, kMaxRules);
        QueryResult result;
        result.kind = QueryResult::RulesKind;
        result.ip = ip;
        result.sourcePort = sourcePort;
        result.tag = tag;
        result.ruleList.reserve(count);
        for (int i = 0; i < count; ++i) {
            // Rules use a single length byte per string, unlike the server info
            // packet which uses a 32-bit length.
            if (pos >= data.size())
                break;
            const int ruleLength = quint8(data[pos]);
            ++pos;
            if (pos + ruleLength >= data.size())
                break;
            RuleInfo rule;
            rule.rule = util::decodeBytes(data.mid(pos, ruleLength));
            pos += ruleLength;
            const int valueLength = quint8(data[pos]);
            ++pos;
            if (pos + valueLength > data.size())
                break;
            rule.value = util::decodeBytes(data.mid(pos, valueLength));
            pos += valueLength;
            result.ruleList.append(rule);
        }
        emit this->result(result);
        return;
    }
    default:
        return;
    }
}

QString QueryClient::resolvedIp(const QString& host) const
{
    const QString trimmed = host.trimmed();
    QHostAddress address;
    if (address.setAddress(trimmed) && address.protocol() == QAbstractSocket::IPv4Protocol)
        return address.toString();
    const auto it = m_resolved.constFind(trimmed);
    if (it != m_resolved.constEnd())
        return it.value();
    return trimmed;
}

QString QueryClient::resolveSync(const QString& host)
{
    const QString trimmed = host.trimmed();
    QHostAddress address;
    if (address.setAddress(trimmed) && address.protocol() == QAbstractSocket::IPv4Protocol)
        return address.toString();
    const auto it = m_resolved.constFind(trimmed);
    if (it != m_resolved.constEnd() && !it.value().isEmpty())
        return it.value();
    const QString ip = util::resolveHost(trimmed);
    m_resolved.insert(trimmed, ip);
    return ip;
}

void QueryClient::clearCache()
{
    m_resolved.clear();
    m_waiting.clear();
    m_lookups.clear();
}
