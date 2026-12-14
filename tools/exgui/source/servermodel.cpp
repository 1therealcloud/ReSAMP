#include "servermodel.h"

#include <QIcon>

#include "util.h"

ServerListModel::ServerListModel(QObject* parent)
    : QAbstractTableModel(parent)
{
}

void ServerListModel::setServers(const QVector<ServerInfo>* servers)
{
    m_servers = servers;
}

void ServerListModel::setOrder(const QVector<int>& order)
{
    if (m_order == order) {
        refresh();
        return;
    }
    beginResetModel();
    m_order = order;
    endResetModel();
}

void ServerListModel::refresh()
{
    if (m_order.isEmpty())
        return;
    emit dataChanged(index(0, 0), index(int(m_order.size()) - 1, ColumnCount - 1));
}

int ServerListModel::serverIndex(int row) const
{
    if (!m_servers || row < 0 || row >= m_order.size())
        return -1;
    const int server = m_order.at(row);
    return server >= 0 && server < m_servers->size() ? server : -1;
}

int ServerListModel::rowCount(const QModelIndex& parent) const
{
    if (parent.isValid())
        return 0;
    return int(m_order.size());
}

int ServerListModel::columnCount(const QModelIndex& parent) const
{
    if (parent.isValid())
        return 0;
    return ColumnCount;
}

QVariant ServerListModel::data(const QModelIndex& index, int role) const
{
    if (!m_servers || !index.isValid())
        return QVariant();
    const int serverIndexValue = serverIndex(index.row());
    if (serverIndexValue < 0)
        return QVariant();
    const ServerInfo& server = m_servers->at(serverIndexValue);

    switch (role) {
    case Qt::DisplayRole:
        switch (index.column()) {
        case HostNameColumn:
            return server.hostName;
        case PlayersColumn:
            return QStringLiteral("%1 / %2").arg(server.players).arg(server.maxPlayers);
        case PingColumn:
            return server.ping == kUnknownPing ? QStringLiteral("-") : QString::number(server.ping);
        case ModeColumn:
            return server.mode;
        case LanguageColumn:
            return server.map;
        default:
            return QVariant();
        }

    case Qt::DecorationRole:
        if (index.column() == PadlockColumn) {
            const QPixmap pixmap = util::padlockPixmap(server.passworded);
            return pixmap.isNull() ? QVariant() : QVariant(QIcon(pixmap));
        }
        return QVariant();

    case Qt::ToolTipRole:
        if (index.column() == HostNameColumn)
            return util::addrPort(server);
        return QVariant();

    case Qt::TextAlignmentRole:
        return int(Qt::AlignLeft | Qt::AlignVCenter);

    default:
        return QVariant();
    }
}

QVariant ServerListModel::headerData(int section, Qt::Orientation orientation, int role) const
{
    if (orientation != Qt::Horizontal)
        return QVariant();
    if (role == Qt::DecorationRole && section == PadlockColumn) {
        const QPixmap pixmap = util::padlockPixmap(false);
        return pixmap.isNull() ? QVariant() : QVariant(QIcon(pixmap));
    }
    if (role == Qt::TextAlignmentRole) {
        // the numeric headers sit against the right edge, as in the original
        if (section == PlayersColumn || section == PingColumn)
            return int(Qt::AlignHCenter | Qt::AlignVCenter);
        return int(Qt::AlignLeft | Qt::AlignVCenter);
    }
    if (role != Qt::DisplayRole)
        return QVariant();
    switch (section) {
    case PadlockColumn:
        return QString();
    case HostNameColumn:
        return QStringLiteral("HostName");
    case PlayersColumn:
        return QStringLiteral("Players");
    case PingColumn:
        return QStringLiteral("Ping");
    case ModeColumn:
        return QStringLiteral("Mode");
    case LanguageColumn:
        return QStringLiteral("Language");
    default:
        return QVariant();
    }
}
