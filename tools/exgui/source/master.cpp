#include "master.h"

#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QJsonParseError>
#include <QJsonValue>
#include <QList>
#include <QNetworkProxy>
#include <QNetworkProxyFactory>
#include <QNetworkProxyQuery>
#include <QNetworkReply>
#include <QNetworkRequest>
#include <QUrl>

namespace {

constexpr char kMasterUrl[] = "https://api.open.mp/servers";
constexpr char kUserAgent[] = "Mozilla/5.0 (compatible; SA:MP v0.3.DL)";

bool sameProxy(const QNetworkProxy& a, const QNetworkProxy& b)
{
    return a.type() == b.type() && a.hostName() == b.hostName()
           && a.port() == b.port() && a.user() == b.user();
}

QNetworkProxy systemProxyForMaster()
{
    const QList<QNetworkProxy> proxies = QNetworkProxyFactory::systemProxyForQuery(
        QNetworkProxyQuery(QUrl(QString::fromLatin1(kMasterUrl))));
    for (const QNetworkProxy& proxy : proxies) {
        if (proxy.type() != QNetworkProxy::NoProxy)
            return proxy;
    }
    return QNetworkProxy(QNetworkProxy::NoProxy);
}

QNetworkProxy proxyFromString(const QString& value)
{
    const QString text = value.trimmed();
    if (text.isEmpty())
        return QNetworkProxy(QNetworkProxy::NoProxy);

    const QString normalized = text.contains(QStringLiteral("://"))
                                   ? text
                                   : QStringLiteral("http://") + text;
    const QUrl url(normalized);
    if (!url.isValid() || url.host().isEmpty())
        return QNetworkProxy(QNetworkProxy::NoProxy);

    QNetworkProxy proxy;
    const QString scheme = url.scheme().toLower();
    if (scheme == QStringLiteral("socks5") || scheme == QStringLiteral("socks5h"))
        proxy.setType(QNetworkProxy::Socks5Proxy);
    else
        proxy.setType(QNetworkProxy::HttpProxy);
    proxy.setHostName(url.host());
    proxy.setPort(quint16(url.port(proxy.type() == QNetworkProxy::Socks5Proxy ? 1080 : 8080)));
    if (!url.userName().isEmpty())
        proxy.setUser(url.userName());
    if (!url.password().isEmpty())
        proxy.setPassword(url.password());
    return proxy;
}

QVector<ServerInfo> parseMasterList(const QByteArray& payload, bool hostedOnly, bool* ok)
{
    QVector<ServerInfo> servers;
    QJsonParseError error{};
    const QJsonDocument document = QJsonDocument::fromJson(payload, &error);
    if (error.error != QJsonParseError::NoError) {
        *ok = false;
        return servers;
    }

    QJsonArray entries;
    if (document.isArray()) {
        entries = document.array();
    } else if (document.isObject()) {
        entries = document.object().value(QStringLiteral("servers")).toArray();
    } else {
        *ok = false;
        return servers;
    }

    for (const QJsonValue& entry : entries) {
        if (!entry.isObject())
            continue;
        const QJsonObject object = entry.toObject();
        const QString ip = object.value(QStringLiteral("ip")).toString().trimmed();
        if (ip.isEmpty())
            continue;

        const QJsonValue premium = object.value(QStringLiteral("pr"));
        const bool hosted = premium.isBool()
                                ? premium.toBool()
                                : premium.toString().trimmed().compare(QStringLiteral("true"), Qt::CaseInsensitive) == 0;
        if (hostedOnly && !hosted)
            continue;

        ServerInfo server;
        const int colon = ip.lastIndexOf(QLatin1Char(':'));
        if (colon >= 0) {
            server.address = ip.left(colon);
            bool portOk = false;
            const int port = ip.mid(colon + 1).toInt(&portOk);
            server.port = portOk && port > 0 && port <= 65535 ? port : kDefaultPort;
        } else {
            server.address = ip;
            server.port = kDefaultPort;
        }
        if (server.address.isEmpty())
            continue;
        server.tag = quint16(server.port);
        server.ping = kUnknownPing;

        // The current open.mp API already returns the browsable information,
        // so the list is usable immediately instead of waiting for a UDP query
        // per server.  The periodic queries still refresh it with live data.
        const QString hostName = object.value(QStringLiteral("hn")).toString().trimmed();
        server.hostName = hostName.isEmpty()
                              ? QStringLiteral("(Retrieving info...) ") + ip
                              : hostName;
        server.players = qBound(0, object.value(QStringLiteral("pc")).toInt(), 1000000);
        server.maxPlayers = qBound(0, object.value(QStringLiteral("pm")).toInt(), 1000000);
        if (server.maxPlayers > 0 && server.players > server.maxPlayers)
            server.players = server.maxPlayers;

        const QString mode = object.value(QStringLiteral("gm")).toString().trimmed();
        server.mode = mode.isEmpty() ? QStringLiteral("-") : mode;
        const QString language = object.value(QStringLiteral("la")).toString().trimmed();
        server.map = language.isEmpty() ? QStringLiteral("-") : language;

        const QJsonValue passworded = object.value(QStringLiteral("pa"));
        server.passworded = passworded.isBool()
                                ? passworded.toBool()
                                : passworded.toString().trimmed().compare(QStringLiteral("true"),
                                                                          Qt::CaseInsensitive) == 0;

        servers.append(server);
    }

    *ok = true;
    return servers;
}

} // namespace

MasterClient::MasterClient(QObject* parent)
    : QObject(parent)
{
}

void MasterClient::fetch(const QString& proxy, bool useSystemProxy, bool hostedOnly)
{
    if (m_reply)
        return;

    m_hostedOnly = hostedOnly;
    m_lastError.clear();
    m_candidates.clear();
    m_attempt = 0;

    const QString customProxy = proxy.trimmed();
    if (!customProxy.isEmpty()) {
        const QNetworkProxy parsed = proxyFromString(customProxy);
        if (parsed.type() == QNetworkProxy::NoProxy) {
            m_lastError = tr("The configured download proxy is invalid. "
                             "Check Settings \u2192 Download Proxy.");
            emit finished(false, {});
            return;
        }
        m_candidates.append(parsed);
    } else {
        const QNetworkProxy systemProxy = systemProxyForMaster();
        const bool hasSystemProxy = systemProxy.type() != QNetworkProxy::NoProxy;
        if (useSystemProxy) {
            // Prefer the system proxy, but still try a direct connection if the
            // proxy is unusable.
            if (hasSystemProxy)
                m_candidates.append(systemProxy);
            m_candidates.append(QNetworkProxy(QNetworkProxy::NoProxy));
        } else {
            // Try direct first (e.g. through a TUN interface).  Many setups
            // cannot reach api.open.mp directly, so automatically fall back to
            // the system proxy instead of leaving the Internet tab empty.
            m_candidates.append(QNetworkProxy(QNetworkProxy::NoProxy));
            if (hasSystemProxy)
                m_candidates.append(systemProxy);
        }
    }

    QVector<QNetworkProxy> unique;
    for (const QNetworkProxy& candidate : m_candidates) {
        bool duplicate = false;
        for (const QNetworkProxy& existing : unique) {
            if (sameProxy(existing, candidate)) {
                duplicate = true;
                break;
            }
        }
        if (!duplicate)
            unique.append(candidate);
    }
    m_candidates = unique;

    startAttempt();
}

void MasterClient::startAttempt()
{
    if (m_attempt < 0 || m_attempt >= m_candidates.size()) {
        emit finished(false, {});
        return;
    }

    const QNetworkProxy proxy = m_candidates.at(m_attempt);
    m_manager.setProxy(proxy);
    if (proxy.type() == QNetworkProxy::NoProxy) {
        emit statusChanged(tr("Connecting to the master server directly..."));
    } else {
        emit statusChanged(tr("Connecting to the master server via proxy %1:%2...")
                               .arg(proxy.hostName())
                               .arg(proxy.port()));
    }

    QNetworkRequest request(QUrl(QString::fromLatin1(kMasterUrl)));
    request.setHeader(QNetworkRequest::UserAgentHeader, QString::fromLatin1(kUserAgent));
    request.setAttribute(QNetworkRequest::RedirectPolicyAttribute,
                         QNetworkRequest::NoLessSafeRedirectPolicy);
#if QT_VERSION >= QT_VERSION_CHECK(5, 15, 0)
    // The timeout covers the whole transfer, and the list is hundreds of
    // kilobytes, so a short one empties the Internet tab on a slow link.  The
    // direct attempt still fails faster than the proxy one.
    request.setTransferTimeout(proxy.type() == QNetworkProxy::NoProxy ? 30000 : 60000);
#endif

    m_reply = m_manager.get(request);
    connect(m_reply, &QNetworkReply::finished, this, &MasterClient::onReplyFinished);
}

void MasterClient::onReplyFinished()
{
    QNetworkReply* reply = m_reply;
    m_reply = nullptr;
    if (!reply)
        return;

    bool ok = reply->error() == QNetworkReply::NoError;
    QByteArray payload;
    QString attemptError;

    if (ok) {
        const int status = reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
        if (status != 200) {
            ok = false;
            attemptError = tr("HTTP status %1").arg(status);
        } else {
            payload = reply->readAll();
        }
    } else {
        attemptError = reply->errorString();
    }

    QVector<ServerInfo> servers;
    if (ok) {
        servers = parseMasterList(payload, m_hostedOnly, &ok);
        if (!ok)
            attemptError = tr("The master server returned an invalid server list.");
    }

    reply->deleteLater();

    if (ok) {
        emit finished(true, servers);
        return;
    }

    if (!attemptError.isEmpty()) {
        if (!m_lastError.isEmpty())
            m_lastError += QLatin1Char('\n');
        m_lastError += attemptError;
    }

    ++m_attempt;
    if (m_attempt < m_candidates.size()) {
        const QNetworkProxy next = m_candidates.at(m_attempt);
        if (next.type() == QNetworkProxy::NoProxy) {
            emit statusChanged(tr("Master server unreachable, retrying directly..."));
        } else {
            emit statusChanged(tr("Master server unreachable, retrying via proxy %1:%2...")
                                   .arg(next.hostName())
                                   .arg(next.port()));
        }
        startAttempt();
        return;
    }

    emit finished(false, servers);
}
