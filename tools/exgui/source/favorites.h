#pragma once

#include <QString>
#include <QVector>

#include "launcher.h"

class QWidget;

// Reader/writer for the SA-MP favorites file (USERDATA.DAT / *.fav).
// The binary layout is byte-compatible with the Windows client:
//   "SAMP", int32 version=1, int32 count and for every server
//   string address, int32 port, string hostname, string server password,
//   string rcon password (strings are int32 length + raw bytes).
namespace favorites {

enum class LoadStatus {
    Ok,
    NotFound,
    Unreadable,
    Invalid,
    BadVersion
};

LoadStatus load(const QString& path, QVector<ServerInfo>& servers, QWidget* parent, bool reportErrors);
bool save(const QString& path, const QVector<ServerInfo>& servers, bool includePasswords,
          bool includeRconPasswords, QWidget* parent = nullptr);

} // namespace favorites
