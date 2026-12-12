#pragma once

#include <QAbstractTableModel>
#include <QVector>

#include "launcher.h"

// Table model for the server browser.  The server vector is owned by the
// MainWindow; the model only stores the order of the currently visible rows.
class ServerListModel : public QAbstractTableModel
{
    Q_OBJECT

public:
    enum Column {
        PadlockColumn = 0,
        HostNameColumn,
        PlayersColumn,
        PingColumn,
        ModeColumn,
        LanguageColumn,
        ColumnCount
    };

    explicit ServerListModel(QObject* parent = nullptr);

    void setServers(const QVector<ServerInfo>* servers);
    void setOrder(const QVector<int>& order);
    void refresh();

    int serverIndex(int row) const;
    const QVector<int>& order() const { return m_order; }

    int rowCount(const QModelIndex& parent = QModelIndex()) const override;
    int columnCount(const QModelIndex& parent = QModelIndex()) const override;
    QVariant data(const QModelIndex& index, int role = Qt::DisplayRole) const override;
    QVariant headerData(int section, Qt::Orientation orientation,
                        int role = Qt::DisplayRole) const override;

private:
    const QVector<ServerInfo>* m_servers = nullptr;
    QVector<int> m_order;
};
