#include "favorites.h"

#include <QDataStream>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QMessageBox>
#include <QWidget>

#include <cstring>

#include "util.h"

namespace favorites {

namespace {

constexpr qint32 kFileVersion = 1;
constexpr qint32 kMaxCount = 1000000;
constexpr qint32 kMaxString = 1 << 20;

bool readString(QDataStream& stream, QString& value)
{
    qint32 length = 0;
    stream >> length;
    if (stream.status() != QDataStream::Ok || length < 0 || length > kMaxString)
        return false;
    QByteArray raw;
    if (length > 0) {
        raw.resize(length);
        if (stream.readRawData(raw.data(), length) != length)
            return false;
    }
    value = util::decodeBytes(raw);
    return true;
}

void writeString(QDataStream& stream, const QString& value)
{
    // Keep the file compatible with the Windows client: strings are stored in
    // the platform 8-bit encoding, not as UTF-16.
    const QByteArray raw = value.toLocal8Bit();
    stream << qint32(raw.size());
    if (!raw.isEmpty())
        stream.writeRawData(raw.constData(), raw.size());
}

} // namespace

LoadStatus load(const QString& path, QVector<ServerInfo>& servers, QWidget* parent, bool reportErrors)
{
    QFile file(path);
    if (!file.exists()) {
        if (reportErrors)
            QMessageBox::critical(parent, QStringLiteral("SA-MP 0.3"), QStringLiteral("File not found."));
        return LoadStatus::NotFound;
    }
    if (!file.open(QIODevice::ReadOnly)) {
        if (reportErrors)
            QMessageBox::critical(parent, QStringLiteral("SA-MP 0.3"),
                                  QStringLiteral("Unable to open the favorites file.\n(%1)").arg(path));
        return LoadStatus::Unreadable;
    }

    QDataStream stream(&file);
    stream.setByteOrder(QDataStream::LittleEndian);

    char tag[4] = {};
    if (stream.readRawData(tag, 4) != 4 || memcmp(tag, "SAMP", 4) != 0) {
        if (reportErrors)
            QMessageBox::critical(parent, QStringLiteral("SA-MP 0.3"), QStringLiteral("Invalid SA-MP file."));
        return LoadStatus::Invalid;
    }

    qint32 version = 0;
    stream >> version;
    if (stream.status() != QDataStream::Ok || version != kFileVersion) {
        if (reportErrors)
            QMessageBox::critical(parent, QStringLiteral("SA-MP 0.3"),
                                  QStringLiteral("Bad SA-MP favorites file version.\n\nYour client may need updating."));
        return LoadStatus::BadVersion;
    }

    qint32 count = 0;
    stream >> count;
    if (stream.status() != QDataStream::Ok || count < 0 || count > kMaxCount) {
        if (reportErrors)
            QMessageBox::critical(parent, QStringLiteral("SA-MP 0.3"), QStringLiteral("Invalid SA-MP file."));
        return LoadStatus::Invalid;
    }

    for (qint32 i = 0; i < count; ++i) {
        ServerInfo server;
        if (!readString(stream, server.address))
            break;
        qint32 port = 0;
        stream >> port;
        if (stream.status() != QDataStream::Ok)
            break;
        if (!readString(stream, server.hostName))
            break;
        if (!readString(stream, server.serverPassword))
            break;
        if (!readString(stream, server.rconPassword))
            break;

        server.address = server.address.trimmed();
        server.port = port > 0 && port <= 65535 ? port : kDefaultPort;
        server.tag = quint16(server.port);
        server.ping = kUnknownPing;
        servers.append(server);
    }

    return LoadStatus::Ok;
}

bool save(const QString& path, const QVector<ServerInfo>& servers, bool includePasswords,
          bool includeRconPasswords, QWidget* parent)
{
    const QString directory = QFileInfo(path).absolutePath();
    if (!directory.isEmpty())
        QDir().mkpath(directory);

    QFile file(path);
    if (!file.open(QIODevice::WriteOnly | QIODevice::Truncate)) {
        QMessageBox::critical(parent, QStringLiteral("SA-MP 0.3"),
                              QStringLiteral("Unable to save the favorites file.\n(%1)").arg(path));
        return false;
    }

    QDataStream stream(&file);
    stream.setByteOrder(QDataStream::LittleEndian);
    stream.writeRawData("SAMP", 4);
    stream << kFileVersion;
    stream << qint32(servers.size());

    for (const ServerInfo& server : servers) {
        writeString(stream, server.address);
        stream << qint32(server.port);
        writeString(stream, server.hostName);
        writeString(stream, includePasswords ? server.serverPassword : QString());
        writeString(stream, includeRconPasswords ? server.rconPassword : QString());
    }

    const bool ok = stream.status() == QDataStream::Ok;
    file.close();
    if (!ok)
        QMessageBox::critical(parent, QStringLiteral("SA-MP 0.3"),
                              QStringLiteral("Unable to save the favorites file.\n(%1)").arg(path));
    return ok;
}

} // namespace favorites
