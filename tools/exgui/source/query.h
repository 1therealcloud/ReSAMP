#pragma once

#include <QByteArray>
#include <QElapsedTimer>
#include <QHash>
#include <QObject>
#include <QSet>
#include <QString>
#include <QUdpSocket>
#include <QVector>

#include "launcher.h"

// Result of a single SA-MP query packet.
struct QueryResult {
    enum Kind { PingKind, InfoKind, PlayersKind, RulesKind };

    Kind kind = PingKind;
    QString ip;
    quint16 sourcePort = 0;
    quint16 tag = 0;
    int ping = 0;
    bool passworded = false;
    int players = 0;
    int maxPlayers = 0;
    QString hostName;
    QString mode;
    QString map;
    QVector<PlayerInfo> playerList;
    QVector<RuleInfo> ruleList;
};

// Sends SA-MP query packets over UDP and parses the responses.  Host name
// lookups are asynchronous so a slow DNS server never blocks the UI.
class QueryClient : public QObject
{
    Q_OBJECT

public:
    explicit QueryClient(QObject* parent = nullptr);
    ~QueryClient() override;

    void query(const QString& host, int port, quint16 tag,
               bool ping, bool info, bool players, bool rules);
    void query(const QueryTarget& target, bool ping, bool info, bool players, bool rules);

    // Non-blocking lookup of the cached address (falls back to the host name).
    QString resolvedIp(const QString& host) const;
    // Blocking lookup, only used for user initiated actions such as Connect.
    QString resolveSync(const QString& host);
    void clearCache();

signals:
    void result(const QueryResult& result);

private:
    struct PendingRequest {
        int port = 0;
        quint16 tag = 0;
        bool ping = false;
        bool info = false;
        bool players = false;
        bool rules = false;
    };

    void send(const QString& ip, const PendingRequest& request);
    void lookup(const QString& host);
    void onReadyRead();
    void processDatagram(const QByteArray& data, const QString& ip, quint16 sourcePort);

    QUdpSocket m_socket;
    QElapsedTimer m_clock;
    QHash<QString, QString> m_resolved; // host -> IPv4, empty value means failure
    QHash<QString, QVector<PendingRequest>> m_waiting;
    QSet<QString> m_lookups;
};
