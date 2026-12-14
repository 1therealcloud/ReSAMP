#pragma once

#include <QString>
#include <QVector>

// Core data types shared by the launcher, the query client and the UI.
// The layout mirrors the original SA-MP server browser structures so the
// existing favorites file format and the SA-MP query protocol stay compatible.

struct PlayerInfo {
    QString name;
    int score = 0;
};

struct RuleInfo {
    QString rule;
    QString value;
};

struct ServerInfo {
    QString address;          // host exactly as it is stored/entered
    QString dottedAddress;    // cached resolved IPv4 address (may be empty)
    bool hasAddress = false;
    int port = 0;
    quint16 tag = 0;          // echoed in the query response, usually == port
    QString hostName;
    bool passworded = false;
    int players = 0;
    int maxPlayers = 0;
    int ping = 0;
    QString mode;             // game mode, shown as "Mode"
    QString map;              // what SA-MP calls "Language" in the browser
    QString serverPassword;
    QString rconPassword;
    QVector<PlayerInfo> playerList;
    QVector<RuleInfo> ruleList;
};

struct QueryTarget {
    QString host;
    int port = 0;
    quint16 tag = 0;
};

enum class SortField { HostName, Players, Ping, Mode, Map };
enum class SortDirection { Up, Down };

enum TabIndex { TabFavorites = 0, TabInternet = 1, TabHosted = 2 };

inline constexpr int kDefaultPort = 7777;
inline constexpr int kRconDefaultPort = 5193;
// A ping of kUnknownPing means "not measured yet" and is displayed as "-".
inline constexpr int kUnknownPing = 9999;

inline QString mainCaption() { return QStringLiteral("San Andreas Multiplayer 0.3.DL"); }
inline QString gameMissingText() { return QStringLiteral("GTA: San Andreas executable not found."); }
