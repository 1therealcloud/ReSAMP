#pragma once

#include <QMainWindow>
#include <QPointer>
#include <QQueue>
#include <QStringList>
#include <QVector>

#include "launcher.h"

class QAction;
class QCheckBox;
class QGroupBox;
class QLabel;
class QLineEdit;
class QProgressDialog;
class QSplitter;
class QTabBar;
class QTableView;
class QTableWidget;
class QTimer;
class QToolBar;
class QWidget;

class LogoWidget;
class MasterClient;
class PingChart;
class QueryClient;
class RconConsole;
class ServerListModel;
struct QueryResult;

class MainWindow : public QMainWindow
{
    Q_OBJECT

public:
    explicit MainWindow(QWidget* parent = nullptr);
    ~MainWindow() override;

    // Returns false when the launcher has to exit without showing the window
    // (a direct "host:port" argument or the Play action of a samp:// URL).
    bool handleCommandLine(const QStringList& arguments);

protected:
    void closeEvent(QCloseEvent* event) override;

private:
    void loadSettings();
    void createActions();
    void createMenus();
    void createToolBar();
    void createCentralWidget();
    void createStatusBar();
    void createTimers();

    void updateServers();
    void updateStatus();
    void updateActions();
    void updateInfoLabels();
    void updateDetails();
    void updateFilterPanelHeight();
    void applySelectionChange();
    int currentServerIndex() const;
    int findServer(const QString& ip, quint16 port) const;
    void restoreSelection(const QString& key);
    void clearServerData();

    void connectClicked();
    void addServerClicked();
    void deleteServerClicked();
    void refreshServerClicked();
    void masterServerUpdateClicked();
    void copyServerInfoClicked();
    void serverPropertiesClicked();
    void remoteConsoleClicked();
    void settingsClicked();
    void importFavoritesClicked();
    void exportFavoritesClicked();
    void toggleFilterPanel();
    void showServersMenu(const QPoint& globalPosition);
    void onHeaderClicked(int section);
    void onTabChanged(int index);
    void onSelectionChanged();
    void onQueryResult(const QueryResult& result);
    void onMasterFinished(bool ok, const QVector<ServerInfo>& servers);
    void onPingTimer();
    void onQueueTimer();
    void onListTimer();

    void setTab(int tab);
    void tabChanged(int newTab);
    bool importFavoritesFile(const QString& path, bool addToCurrent, bool reportErrors);
    void saveFavorites();
    void saveState();
    void enqueueServer(const ServerInfo& server);
    void enqueueAllServers();
    void refreshSelectedServer();
    void serverConnect(const QString& host, int port, const QString& password);
    bool ensureGameExecutable();
    // A nickname is what makes the client a network launch at all, so a link or
    // a "host:port" argument asks for one instead of starting single player.
    bool ensureNickname();
    void addServer(const QString& text);
    void finishMasterProgress();
    static void parseHostPort(const QString& text, QString& host, int& port);

    // Actions.
    QAction* m_actConnect = nullptr;
    QAction* m_actAddServer = nullptr;
    QAction* m_actDeleteServer = nullptr;
    QAction* m_actRefreshServer = nullptr;
    QAction* m_actMasterUpdate = nullptr;
    QAction* m_actCopyInfo = nullptr;
    QAction* m_actProperties = nullptr;
    QAction* m_actRcon = nullptr;
    QAction* m_actSettings = nullptr;
    QAction* m_actHelpTopics = nullptr;
    QAction* m_actWebsite = nullptr;
    QAction* m_actAbout = nullptr;
    QAction* m_actImport = nullptr;
    QAction* m_actExport = nullptr;
    QAction* m_actExit = nullptr;
    QAction* m_actViewFilter = nullptr;
    QAction* m_actViewStatus = nullptr;

    // Tool bar.
    QToolBar* m_toolBar = nullptr;
    QLineEdit* m_nameEdit = nullptr;
    LogoWidget* m_logo = nullptr;

    // Filter / server info strip below the lists.
    QWidget* m_filterPanel = nullptr;
    QGroupBox* m_filterGroup = nullptr;
    QGroupBox* m_infoGroup = nullptr;
    QWidget* m_infoContent = nullptr;
    QLineEdit* m_modeEdit = nullptr;
    QLineEdit* m_mapEdit = nullptr;
    QCheckBox* m_notFull = nullptr;
    QCheckBox* m_notEmpty = nullptr;
    QCheckBox* m_noPass = nullptr;
    QLineEdit* m_infoAddress = nullptr;
    QLabel* m_infoPlayers = nullptr;
    QLabel* m_infoPing = nullptr;
    QLabel* m_infoMode = nullptr;
    QLabel* m_infoMap = nullptr;
    PingChart* m_chart = nullptr;

    // Server / players / rules views.
    QSplitter* m_mainSplitter = nullptr;
    QSplitter* m_rightSplitter = nullptr;
    QTableView* m_serverView = nullptr;
    ServerListModel* m_model = nullptr;
    QTableWidget* m_playersTable = nullptr;
    QTableWidget* m_rulesTable = nullptr;
    QLabel* m_urlLabel = nullptr;
    QTabBar* m_tabs = nullptr;

    // Services.
    QueryClient* m_query = nullptr;
    MasterClient* m_master = nullptr;
    QTimer* m_pingTimer = nullptr;
    QTimer* m_queueTimer = nullptr;
    QTimer* m_listTimer = nullptr;

    // State.
    QVector<ServerInfo> m_servers;
    QVector<int> m_order;
    QQueue<QueryTarget> m_queryQueue;
    int m_selectedServer = -1;
    int m_tab = TabFavorites;
    bool m_filterVisible = true;
    bool m_sortDirty = false;
    SortField m_sortField = SortField::HostName;
    SortDirection m_sortDirection = SortDirection::Up;
    int m_pingCounter = 0;
    bool m_favoritesChanged = false;
    bool m_updating = false;
    bool m_detailsDirty = true;

    QString m_gtaExe;
    QString m_modelCache;
    QString m_proxy;
    bool m_useSystemProxy = false;
    bool m_startWindowed = false;

    QPointer<RconConsole> m_console;
    QPointer<QProgressDialog> m_masterProgress;
};
