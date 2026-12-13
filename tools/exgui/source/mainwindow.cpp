#include "mainwindow.h"

#include <QAction>
#include <QApplication>
#include <QCheckBox>
#include <QClipboard>
#include <QCloseEvent>
#include <QDir>
#include <QFileDialog>
#include <QFileInfo>
#include <QGridLayout>
#include <QGroupBox>
#include <QHBoxLayout>
#include <QHeaderView>
#include <QItemSelectionModel>
#include <QLabel>
#include <QLineEdit>
#include <QMenu>
#include <QMenuBar>
#include <QMessageBox>
#include <QProgressDialog>
#include <QPushButton>
#include <QScrollBar>
#include <QSplitter>
#include <QStatusBar>
#include <QTabBar>
#include <QTableView>
#include <QTableWidget>
#include <QTimer>
#include <QToolBar>
#include <QVBoxLayout>

#include <algorithm>

#include "dialogs.h"
#include "favorites.h"
#include "logowidget.h"
#include "master.h"
#include "pingchart.h"
#include "query.h"
#include "rcon.h"
#include "servermodel.h"
#include "settings.h"
#include "util.h"

namespace {

constexpr int kFilterPanelHeight = 100;
constexpr int kCollapsedPanelHeight = 30;
constexpr int kRightPanelWidth = 216;
constexpr int kServerRowHeight = 18;

void configureDetailsTable(QTableWidget* table, const QString& first, const QString& second,
                           int firstWidth, int secondWidth)
{
    table->setColumnCount(2);
    table->setHorizontalHeaderLabels({first, second});
    table->setSelectionMode(QAbstractItemView::NoSelection);
    table->setEditTriggers(QAbstractItemView::NoEditTriggers);
    table->setShowGrid(false);
    table->setAlternatingRowColors(true);
    table->setWordWrap(false);
    table->verticalHeader()->hide();
    table->verticalHeader()->setDefaultSectionSize(kServerRowHeight);
    table->horizontalHeader()->setHighlightSections(false);
    table->horizontalHeader()->setDefaultAlignment(Qt::AlignLeft | Qt::AlignVCenter);
    table->horizontalHeader()->setSectionResizeMode(0, QHeaderView::Interactive);
    table->horizontalHeader()->setSectionResizeMode(1, QHeaderView::Interactive);
    table->setColumnWidth(0, firstWidth);
    // stretch-last fills from a small seed width; keeping the nominal width
    // here would make the last section force a horizontal scrollbar instead
    // of shrinking to the available space
    table->setColumnWidth(1, qMin(secondWidth, 20));
    table->horizontalHeader()->setStretchLastSection(true);
    table->setHorizontalScrollMode(QAbstractItemView::ScrollPerPixel);
    table->setVerticalScrollMode(QAbstractItemView::ScrollPerPixel);
}

} // namespace

MainWindow::MainWindow(QWidget* parent)
    : QMainWindow(parent)
{
    setWindowTitle(mainCaption());
    resize(823, 570);
    setMinimumSize(560, 460);

    m_query = new QueryClient(this);
    connect(m_query, &QueryClient::result, this, &MainWindow::onQueryResult);
    m_master = new MasterClient(this);
    connect(m_master, &MasterClient::finished, this, &MainWindow::onMasterFinished);
    connect(m_master, &MasterClient::statusChanged, this, [this](const QString& status) {
        if (m_masterProgress)
            m_masterProgress->setLabelText(status);
    });

    createActions();
    createMenus();
    createToolBar();
    createCentralWidget();
    createStatusBar();
    createTimers();

    loadSettings();
    util::ensureUserFilesFolders();

    m_tab = TabFavorites;
    if (QFileInfo::exists(util::userDataPath()))
        importFavoritesFile(util::userDataPath(), false, false);
    updateServers();
    m_serverView->setFocus(Qt::OtherFocusReason);
}

MainWindow::~MainWindow()
{
    // The model only holds indices into m_servers, but detach the view first so
    // no data() call can happen while members are being destroyed.
    if (m_serverView)
        m_serverView->setModel(nullptr);
    if (m_model)
        m_model->setServers(nullptr);
}

void MainWindow::createActions()
{
    const auto makeAction = [this](const QString& text, int iconIndex,
                                   void (MainWindow::*slot)()) {
        auto* action = new QAction(text, this);
        if (iconIndex >= 0)
            action->setIcon(util::icon(iconIndex));
        connect(action, &QAction::triggered, this, slot);
        return action;
    };

    m_actConnect = makeAction(tr("Connect"), util::IcConnect, &MainWindow::connectClicked);
    m_actAddServer = makeAction(tr("Add Server"), util::IcAddServer, &MainWindow::addServerClicked);
    m_actDeleteServer = makeAction(tr("Delete Server"), util::IcDeleteServer, &MainWindow::deleteServerClicked);
    m_actRefreshServer = makeAction(tr("Refresh Server"), util::IcRefresh, &MainWindow::refreshServerClicked);
    m_actMasterUpdate = makeAction(tr("Master Server Update"), util::IcMasterUpdate,
                                   &MainWindow::masterServerUpdateClicked);
    m_actCopyInfo = makeAction(tr("Copy Server Info"), util::IcCopyInfo, &MainWindow::copyServerInfoClicked);
    m_actProperties = makeAction(tr("Server Properties"), util::IcProperties,
                                 &MainWindow::serverPropertiesClicked);
    m_actRcon = makeAction(tr("Remote Console"), util::IcConsole, &MainWindow::remoteConsoleClicked);
    m_actSettings = makeAction(tr("Settings"), util::IcSettings, &MainWindow::settingsClicked);
    m_actImport = makeAction(tr("Import Favorites List"), util::IcImport, &MainWindow::importFavoritesClicked);
    m_actExport = makeAction(tr("Export Favorites List"), util::IcExport, &MainWindow::exportFavoritesClicked);

    m_actExit = new QAction(util::icon(util::IcExit), tr("Exit"), this);
    connect(m_actExit, &QAction::triggered, this, [this] { close(); });

    m_actHelpTopics = new QAction(util::icon(util::IcHelp), tr("Help Topics"), this);
    connect(m_actHelpTopics, &QAction::triggered, this,
            [] { util::openUrl(QStringLiteral("http://wiki.sa-mp.com/")); });
    m_actWebsite = new QAction(util::icon(util::IcWebsite), tr("SA-MP.com"), this);
    connect(m_actWebsite, &QAction::triggered, this,
            [] { util::openUrl(QStringLiteral("http://www.sa-mp.com/")); });
    m_actAbout = new QAction(util::icon(util::IcAbout), tr("About"), this);
    connect(m_actAbout, &QAction::triggered, this, [this] {
        AboutDialog dialog(this);
        dialog.exec();
    });

    m_actViewFilter = new QAction(tr("Filter / Server Info"), this);
    m_actViewFilter->setCheckable(true);
    m_actViewFilter->setChecked(true);
    connect(m_actViewFilter, &QAction::toggled, this, [this](bool checked) {
        m_filterVisible = checked;
        updateFilterPanelHeight();
        updateServers();
    });

    m_actViewStatus = new QAction(tr("Status Bar"), this);
    m_actViewStatus->setCheckable(true);
    m_actViewStatus->setChecked(true);
    connect(m_actViewStatus, &QAction::toggled, this, [this](bool checked) {
        statusBar()->setVisible(checked);
    });
}

void MainWindow::createMenus()
{
    QMenu* fileMenu = menuBar()->addMenu(tr("File"));
    fileMenu->addAction(m_actImport);
    fileMenu->addAction(m_actExport);
    fileMenu->addSeparator();
    fileMenu->addAction(m_actExit);

    QMenu* viewMenu = menuBar()->addMenu(tr("View"));
    viewMenu->addAction(m_actViewFilter);
    viewMenu->addSeparator();
    viewMenu->addAction(m_actViewStatus);

    QMenu* serversMenu = menuBar()->addMenu(tr("Servers"));
    serversMenu->addAction(m_actConnect);
    serversMenu->addSeparator();
    serversMenu->addAction(m_actAddServer);
    serversMenu->addAction(m_actDeleteServer);
    serversMenu->addAction(m_actRefreshServer);
    serversMenu->addSeparator();
    serversMenu->addAction(m_actMasterUpdate);
    serversMenu->addSeparator();
    serversMenu->addAction(m_actCopyInfo);
    serversMenu->addAction(m_actProperties);

    QMenu* toolsMenu = menuBar()->addMenu(tr("Tools"));
    toolsMenu->addAction(m_actRcon);
    toolsMenu->addSeparator();
    toolsMenu->addAction(m_actSettings);

    QMenu* helpMenu = menuBar()->addMenu(tr("Help"));
    helpMenu->addAction(m_actHelpTopics);
    helpMenu->addSeparator();
    helpMenu->addAction(m_actWebsite);
    helpMenu->addSeparator();
    helpMenu->addAction(m_actAbout);
}

void MainWindow::createToolBar()
{
    m_toolBar = addToolBar(tr("Main"));
    m_toolBar->setMovable(false);
    m_toolBar->setFloatable(false);
    m_toolBar->setFixedHeight(30);
    m_toolBar->setIconSize(QSize(16, 16));
    m_toolBar->setToolButtonStyle(Qt::ToolButtonIconOnly);

    m_toolBar->addAction(m_actConnect);
    m_toolBar->addSeparator();
    m_toolBar->addAction(m_actAddServer);
    m_toolBar->addAction(m_actDeleteServer);
    m_toolBar->addAction(m_actRefreshServer);
    m_toolBar->addSeparator();
    m_toolBar->addAction(m_actMasterUpdate);
    m_toolBar->addSeparator();
    m_toolBar->addAction(m_actCopyInfo);
    m_toolBar->addAction(m_actProperties);
    m_toolBar->addSeparator();
    m_toolBar->addAction(m_actRcon);
    m_toolBar->addAction(m_actSettings);
    m_toolBar->addSeparator();
    m_toolBar->addAction(m_actHelpTopics);
    m_toolBar->addAction(m_actAbout);

    m_toolBar->addWidget(new QLabel(QStringLiteral("   Name: "), this));
    m_nameEdit = new QLineEdit(this);
    m_nameEdit->setMaxLength(30);
    m_nameEdit->setFixedWidth(170);
    m_nameEdit->setFixedHeight(20);
    m_toolBar->addWidget(m_nameEdit);

    auto* spacer = new QWidget(this);
    spacer->setSizePolicy(QSizePolicy::Expanding, QSizePolicy::Preferred);
    m_toolBar->addWidget(spacer);

    m_logo = new LogoWidget(this);
    m_toolBar->addWidget(m_logo);

    auto* logoMargin = new QWidget(this);
    logoMargin->setFixedWidth(4);
    m_toolBar->addWidget(logoMargin);
    connect(m_logo, &LogoWidget::clicked, this, [this] {
        AboutDialog dialog(this);
        dialog.exec();
    });
}

void MainWindow::createCentralWidget()
{
    auto* central = new QWidget(this);
    auto* mainLayout = new QVBoxLayout(central);
    mainLayout->setContentsMargins(0, 0, 0, 0);
    mainLayout->setSpacing(0);

    m_filterPanel = new QWidget(central);
    auto* panelLayout = new QHBoxLayout(m_filterPanel);
    panelLayout->setContentsMargins(0, 0, 0, 0);
    panelLayout->setSpacing(0);

    // Filter panel.
    m_filterGroup = new QGroupBox(tr(" Filter "), m_filterPanel);
    m_filterGroup->setFixedWidth(241);
    QFont compactFont = m_filterGroup->font();
    compactFont.setPixelSize(11);
    m_filterGroup->setFont(compactFont);

    auto* filterLayout = new QVBoxLayout(m_filterGroup);
    filterLayout->setContentsMargins(3, 0, 6, 4);
    filterLayout->setSpacing(2);

    // the original has the captions above their edits and the three checks in
    // a column to the right, not a two-row form
    auto* filterBody = new QHBoxLayout;
    filterBody->setContentsMargins(0, 0, 0, 0);
    filterBody->setSpacing(12);

    auto* filterFields = new QVBoxLayout;
    filterFields->setContentsMargins(0, 0, 0, 0);
    filterFields->setSpacing(1);
    auto* modeCaption = new QLabel(tr("Mode:"), m_filterGroup);
    auto* languageCaption = new QLabel(tr("Language:"), m_filterGroup);
    m_modeEdit = new QLineEdit(m_filterGroup);
    m_modeEdit->setClearButtonEnabled(true);
    m_modeEdit->setFixedWidth(119);
    m_mapEdit = new QLineEdit(m_filterGroup);
    m_mapEdit->setClearButtonEnabled(true);
    m_mapEdit->setFixedWidth(119);
    filterFields->addWidget(modeCaption);
    filterFields->addWidget(m_modeEdit);
    filterFields->addSpacing(4);
    filterFields->addWidget(languageCaption);
    filterFields->addWidget(m_mapEdit);
    filterBody->addLayout(filterFields);

    auto* checks = new QVBoxLayout;
    checks->setContentsMargins(0, 13, 0, 0);
    checks->setSpacing(3);
    m_notFull = new QCheckBox(tr("Not Full"), m_filterGroup);
    m_notEmpty = new QCheckBox(tr("Not Empty"), m_filterGroup);
    m_noPass = new QCheckBox(tr("No Password"), m_filterGroup);
    checks->addWidget(m_notFull);
    checks->addWidget(m_notEmpty);
    checks->addWidget(m_noPass);
    filterBody->addLayout(checks);
    filterLayout->addLayout(filterBody);
    filterLayout->addStretch(1);

    // Server info panel.
    m_infoGroup = new QGroupBox(tr(" Server Info "), m_filterPanel);
    m_infoGroup->setFont(compactFont);
    auto* infoLayout = new QVBoxLayout(m_infoGroup);
    infoLayout->setContentsMargins(4, 0, 4, 2);

    m_infoContent = new QWidget(m_infoGroup);
    auto* contentLayout = new QHBoxLayout(m_infoContent);
    contentLayout->setContentsMargins(0, 0, 0, 0);
    contentLayout->setSpacing(8);

    auto* infoGrid = new QGridLayout;
    infoGrid->setContentsMargins(0, 0, 0, 0);
    infoGrid->setHorizontalSpacing(4);
    infoGrid->setVerticalSpacing(1);

    const auto addInfoRow = [infoGrid](int row, const QString& caption, QWidget* value) {
        auto* label = new QLabel(caption);
        QFont font = label->font();
        font.setBold(true);
        label->setFont(font);
        infoGrid->addWidget(label, row, 0);
        infoGrid->addWidget(value, row, 1);
    };

    m_infoAddress = new QLabel(QStringLiteral("- - -"), m_infoContent);
    m_infoAddress->setFixedWidth(175);
    m_infoAddress->setFixedHeight(16);
    m_infoAddress->setAlignment(Qt::AlignLeft | Qt::AlignVCenter);
    m_infoAddress->setTextInteractionFlags(Qt::TextSelectableByMouse);
    m_infoPlayers = new QLabel(QStringLiteral("- - -"), m_infoContent);
    m_infoPing = new QLabel(QStringLiteral("- - -"), m_infoContent);
    m_infoMode = new QLabel(QStringLiteral("- - -"), m_infoContent);
    m_infoMap = new QLabel(QStringLiteral("- - -"), m_infoContent);

    addInfoRow(0, tr("Address:"), m_infoAddress);
    addInfoRow(1, tr("Players:"), m_infoPlayers);
    addInfoRow(2, tr("Ping:"), m_infoPing);
    addInfoRow(3, tr("Mode:"), m_infoMode);
    addInfoRow(4, tr("Language:"), m_infoMap);
    infoGrid->setColumnStretch(1, 1);
    contentLayout->addLayout(infoGrid);

    m_chart = new PingChart(m_infoContent);
    connect(m_chart, &PingChart::doubleClicked, this, &MainWindow::toggleFilterPanel);
    contentLayout->addWidget(m_chart, 1);
    infoLayout->addWidget(m_infoContent, 1);

    m_infoGroup->setContextMenuPolicy(Qt::CustomContextMenu);
    connect(m_infoGroup, &QWidget::customContextMenuRequested, this, [this](const QPoint& position) {
        showServersMenu(m_infoGroup->mapToGlobal(position));
    });

    panelLayout->addWidget(m_filterGroup);
    panelLayout->addWidget(m_infoGroup, 1);
    m_filterPanel->setFixedHeight(kFilterPanelHeight);

    // Server table.
    m_model = new ServerListModel(this);
    m_model->setServers(&m_servers);
    m_serverView = new QTableView(central);
    m_serverView->setModel(m_model);
    m_serverView->setSelectionBehavior(QAbstractItemView::SelectRows);
    m_serverView->setSelectionMode(QAbstractItemView::SingleSelection);
    m_serverView->setEditTriggers(QAbstractItemView::NoEditTriggers);
    m_serverView->setShowGrid(false);
    m_serverView->setAlternatingRowColors(true);
    m_serverView->setWordWrap(false);
    m_serverView->verticalHeader()->hide();
    m_serverView->verticalHeader()->setDefaultSectionSize(kServerRowHeight);
    m_serverView->horizontalHeader()->setHighlightSections(false);
    m_serverView->horizontalHeader()->setDefaultAlignment(Qt::AlignLeft | Qt::AlignVCenter);
    m_serverView->horizontalHeader()->setSectionsClickable(true);
    m_serverView->horizontalHeader()->setSortIndicatorShown(true);
    m_serverView->horizontalHeader()->setSectionResizeMode(ServerListModel::PadlockColumn,
                                                          QHeaderView::Fixed);
    for (int column = 1; column < ServerListModel::ColumnCount; ++column)
        m_serverView->horizontalHeader()->setSectionResizeMode(column, QHeaderView::Interactive);
    m_serverView->horizontalHeader()->setStretchLastSection(true);
    m_serverView->setColumnWidth(ServerListModel::PadlockColumn, 28);
    m_serverView->setColumnWidth(ServerListModel::HostNameColumn, 250);
    m_serverView->setColumnWidth(ServerListModel::PlayersColumn, 60);
    m_serverView->setColumnWidth(ServerListModel::PingColumn, 40);
    m_serverView->setColumnWidth(ServerListModel::ModeColumn, 120);
    m_serverView->setColumnWidth(ServerListModel::LanguageColumn, 90);
    m_serverView->setHorizontalScrollMode(QAbstractItemView::ScrollPerPixel);
    m_serverView->setVerticalScrollMode(QAbstractItemView::ScrollPerPixel);
    m_serverView->setContextMenuPolicy(Qt::CustomContextMenu);
    m_serverView->horizontalHeader()->setSortIndicator(ServerListModel::HostNameColumn,
                                                      Qt::AscendingOrder);

    connect(m_serverView->horizontalHeader(), &QHeaderView::sectionClicked,
            this, &MainWindow::onHeaderClicked);
    connect(m_serverView->selectionModel(), &QItemSelectionModel::selectionChanged,
            this, &MainWindow::onSelectionChanged);
    connect(m_serverView, &QTableView::doubleClicked, this,
            [this](const QModelIndex&) { serverPropertiesClicked(); });
    connect(m_serverView, &QWidget::customContextMenuRequested, this, [this](const QPoint& position) {
        showServersMenu(m_serverView->viewport()->mapToGlobal(position));
    });

    // Players / rules.
    m_playersTable = new QTableWidget(0, 2, central);
    configureDetailsTable(m_playersTable, tr("Player"), tr("Score"), 140, 60);
    m_rulesTable = new QTableWidget(0, 2, central);
    configureDetailsTable(m_rulesTable, tr("Rule"), tr("Value"), 120, 100);

    m_urlLabel = new QLabel(central);
    m_urlLabel->setAlignment(Qt::AlignCenter);
    m_urlLabel->setTextFormat(Qt::RichText);
    m_urlLabel->setOpenExternalLinks(true);
    m_urlLabel->setFixedHeight(22);
    m_urlLabel->setTextInteractionFlags(Qt::TextBrowserInteraction);

    auto* rulesPanel = new QWidget(central);
    auto* rulesLayout = new QVBoxLayout(rulesPanel);
    rulesLayout->setContentsMargins(0, 0, 0, 0);
    rulesLayout->setSpacing(0);
    rulesLayout->addWidget(m_rulesTable, 1);
    rulesLayout->addWidget(m_urlLabel);

    m_rightSplitter = new QSplitter(Qt::Vertical, central);
    m_rightSplitter->addWidget(m_playersTable);
    m_rightSplitter->addWidget(rulesPanel);
    m_rightSplitter->setChildrenCollapsible(false);
    m_rightSplitter->setHandleWidth(2);
    m_rightSplitter->setSizes({256, 123});

    m_mainSplitter = new QSplitter(Qt::Horizontal, central);
    m_mainSplitter->addWidget(m_serverView);
    m_mainSplitter->addWidget(m_rightSplitter);
    m_mainSplitter->setStretchFactor(0, 1);
    m_mainSplitter->setStretchFactor(1, 0);
    m_mainSplitter->setChildrenCollapsible(false);
    m_mainSplitter->setHandleWidth(6);
    m_mainSplitter->setSizes({823 - kRightPanelWidth - 6, kRightPanelWidth});
    mainLayout->addWidget(m_mainSplitter, 1);

    // The filter / server info strip sits below the lists and above the tabs,
    // matching the layout of the original SA-MP launcher.
    mainLayout->addWidget(m_filterPanel);

    m_tabs = new QTabBar(central);
    m_tabs->setExpanding(false);
    m_tabs->addTab(tr("Favorites"));
    m_tabs->addTab(tr("Internet"));
    m_tabs->addTab(tr("Hosted"));
    connect(m_tabs, &QTabBar::currentChanged, this, &MainWindow::onTabChanged);
    mainLayout->addWidget(m_tabs, 0, Qt::AlignLeft);

    setCentralWidget(central);

    connect(m_modeEdit, &QLineEdit::textChanged, this, [this] {
        if (!m_updating)
            updateServers();
    });
    connect(m_mapEdit, &QLineEdit::textChanged, this, [this] {
        if (!m_updating)
            updateServers();
    });
    const auto filterChanged = [this](bool) {
        if (!m_updating)
            updateServers();
    };
    connect(m_notFull, &QCheckBox::toggled, this, filterChanged);
    connect(m_notEmpty, &QCheckBox::toggled, this, filterChanged);
    connect(m_noPass, &QCheckBox::toggled, this, filterChanged);

    updateFilterPanelHeight();
}

void MainWindow::createStatusBar()
{
    statusBar()->setFixedHeight(19);
    statusBar()->showMessage(tr("Client Loaded."));
}

void MainWindow::createTimers()
{
    m_pingTimer = new QTimer(this);
    m_pingTimer->setInterval(1500);
    connect(m_pingTimer, &QTimer::timeout, this, &MainWindow::onPingTimer);
    m_pingTimer->start();

    m_queueTimer = new QTimer(this);
    m_queueTimer->setInterval(100);
    connect(m_queueTimer, &QTimer::timeout, this, &MainWindow::onQueueTimer);
    m_queueTimer->start();

    m_listTimer = new QTimer(this);
    m_listTimer->setInterval(200);
    connect(m_listTimer, &QTimer::timeout, this, &MainWindow::onListTimer);
    m_listTimer->start();
}

void MainWindow::loadSettings()
{
    m_nameEdit->setText(settings::value(QStringLiteral("PlayerName")));

    m_gtaExe = settings::value(QStringLiteral("gta_sa_exe"));
#ifndef Q_OS_WIN
    // A path saved by an older build may point to gta_sa.exe; Linux uses the
    // native gta_sa binary instead.
    if (m_gtaExe.endsWith(QStringLiteral(".exe"), Qt::CaseInsensitive)) {
        const QString native = util::detectGameExecutable();
        if (!native.isEmpty()) {
            m_gtaExe = native;
            settings::setValue(QStringLiteral("gta_sa_exe"), m_gtaExe);
        }
    }
#endif
    if (m_gtaExe.isEmpty()) {
        m_gtaExe = util::detectGameExecutable();
        if (!m_gtaExe.isEmpty())
            settings::setValue(QStringLiteral("gta_sa_exe"), m_gtaExe);
    }

    m_modelCache = settings::value(QStringLiteral("model_cache"));
    m_proxy = settings::value(QStringLiteral("artwork_proxy"));
    m_useSystemProxy = settings::boolValue(QStringLiteral("UseSystemProxy"), false);
    m_startWindowed = settings::boolValue(QStringLiteral("StartWindowed"), false);
}

void MainWindow::updateFilterPanelHeight()
{
    m_filterGroup->setVisible(m_filterVisible);
    m_infoContent->setVisible(m_filterVisible);
    m_chart->setVisible(m_filterVisible);
    m_filterPanel->setFixedHeight(m_filterVisible ? kFilterPanelHeight : kCollapsedPanelHeight);
}

int MainWindow::currentServerIndex() const
{
    if (!m_serverView || !m_model)
        return -1;
    const QModelIndex current = m_serverView->currentIndex();
    if (!current.isValid())
        return -1;
    return m_model->serverIndex(current.row());
}

void MainWindow::restoreSelection(const QString& key)
{
    if (m_order.isEmpty()) {
        m_serverView->setCurrentIndex(QModelIndex());
        return;
    }

    int row = -1;
    if (!key.isEmpty()) {
        for (int i = 0; i < m_order.size(); ++i) {
            if (util::queryKey(m_servers.at(m_order.at(i))) == key) {
                row = i;
                break;
            }
        }
    }
    if (row < 0)
        row = 0;
    m_serverView->setCurrentIndex(m_model->index(row, 0));
}

void MainWindow::updateServers()
{
    const QString selectedKey =
        m_selectedServer >= 0 && m_selectedServer < m_servers.size()
            ? util::queryKey(m_servers.at(m_selectedServer))
            : QString();

    const bool wasUpdating = m_updating;
    m_updating = true;

    if (m_sortDirty) {
        std::stable_sort(m_servers.begin(), m_servers.end(), [this](const ServerInfo& a, const ServerInfo& b) {
            int comparison = 0;
            switch (m_sortField) {
            case SortField::HostName:
                comparison = QString::compare(a.hostName, b.hostName, Qt::CaseInsensitive);
                break;
            case SortField::Players:
                comparison = a.players < b.players ? -1 : (a.players > b.players ? 1 : 0);
                break;
            case SortField::Ping:
                comparison = a.ping < b.ping ? -1 : (a.ping > b.ping ? 1 : 0);
                break;
            case SortField::Mode:
                comparison = QString::compare(a.mode, b.mode, Qt::CaseInsensitive);
                break;
            case SortField::Map:
                comparison = QString::compare(a.map, b.map, Qt::CaseInsensitive);
                break;
            }
            return comparison < 0;
        });
        m_sortDirty = false;
    }

    QVector<int> order;
    if (m_filterVisible) {
        const QString filterMode = m_modeEdit->text().trimmed().toLower();
        const QString filterLanguage = m_mapEdit->text().trimmed().toLower();
        const bool notFull = m_notFull->isChecked();
        const bool notEmpty = m_notEmpty->isChecked();
        const bool noPassword = m_noPass->isChecked();

        for (int i = 0; i < m_servers.size(); ++i) {
            const ServerInfo& server = m_servers.at(i);
            bool hidden = false;
            if (!filterMode.isEmpty() && !server.mode.toLower().contains(filterMode))
                hidden = true;
            if (!filterLanguage.isEmpty() && !server.map.toLower().contains(filterLanguage))
                hidden = true;
            if (notFull && server.players == server.maxPlayers)
                hidden = true;
            if (notEmpty && server.players == 0)
                hidden = true;
            if (noPassword && server.passworded)
                hidden = true;
            if (server.maxPlayers < 1 && m_tab != TabFavorites)
                hidden = true;
            if (!hidden)
                order.append(i);
        }
    } else {
        for (int i = 0; i < m_servers.size(); ++i) {
            if (m_servers.at(i).maxPlayers > 0 || m_tab == TabFavorites)
                order.append(i);
        }
    }

    if (m_sortDirection == SortDirection::Down)
        std::reverse(order.begin(), order.end());

    m_order = order;
    m_model->setOrder(order);
    restoreSelection(selectedKey);

    m_updating = wasUpdating;

    const int index = currentServerIndex();
    if (index != m_selectedServer) {
        m_selectedServer = index;
        m_chart->clear();
        m_detailsDirty = true;
        applySelectionChange();
    } else {
        if (m_detailsDirty)
            updateDetails();
        updateInfoLabels();
        updateActions();
    }
    updateStatus();
}

void MainWindow::applySelectionChange()
{
    updateInfoLabels();
    updateDetails();
    updateActions();
    if (m_selectedServer >= 0)
        refreshSelectedServer();
}

void MainWindow::updateInfoLabels()
{
    if (m_selectedServer < 0 || m_selectedServer >= m_servers.size()) {
        m_infoAddress->setText(QStringLiteral("- - -"));
        m_infoPlayers->setText(QStringLiteral("- - -"));
        m_infoPing->setText(QStringLiteral("- - -"));
        m_infoMode->setText(QStringLiteral("- - -"));
        m_infoMap->setText(QStringLiteral("- - -"));
        m_infoGroup->setTitle(tr(" Server Info "));
        return;
    }

    const ServerInfo& server = m_servers.at(m_selectedServer);
    m_infoAddress->setText(util::addrPort(server));
    m_infoPlayers->setText(QStringLiteral("%1 / %2").arg(server.players).arg(server.maxPlayers));
    m_infoPing->setText(server.ping == kUnknownPing ? QStringLiteral("-") : QString::number(server.ping));
    m_infoMode->setText(server.mode);
    m_infoMap->setText(server.map);
    const QString name = server.hostName.isEmpty() ? util::addrPort(server) : server.hostName;
    m_infoGroup->setTitle(QStringLiteral(" Server Info: %1 ").arg(name));
}

void MainWindow::updateDetails()
{
    const int playersScroll = m_playersTable->verticalScrollBar()->value();
    const int rulesScroll = m_rulesTable->verticalScrollBar()->value();

    m_playersTable->setUpdatesEnabled(false);
    m_rulesTable->setUpdatesEnabled(false);
    m_playersTable->clearContents();
    m_rulesTable->clearContents();

    if (m_selectedServer >= 0 && m_selectedServer < m_servers.size()) {
        const ServerInfo& server = m_servers.at(m_selectedServer);

        m_playersTable->setRowCount(server.playerList.size());
        for (int i = 0; i < server.playerList.size(); ++i) {
            const PlayerInfo& player = server.playerList.at(i);
            m_playersTable->setItem(i, 0, new QTableWidgetItem(player.name));
            m_playersTable->setItem(i, 1, new QTableWidgetItem(QString::number(player.score)));
        }

        m_rulesTable->setRowCount(server.ruleList.size());
        QString url;
        for (int i = 0; i < server.ruleList.size(); ++i) {
            const RuleInfo& rule = server.ruleList.at(i);
            m_rulesTable->setItem(i, 0, new QTableWidgetItem(rule.rule));
            m_rulesTable->setItem(i, 1, new QTableWidgetItem(rule.value));
            if (rule.rule.compare(QStringLiteral("weburl"), Qt::CaseInsensitive) == 0)
                url = rule.value.trimmed();
        }

        if (url.isEmpty()) {
            m_urlLabel->clear();
        } else {
            QString link = url;
            if (!link.contains(QStringLiteral("://")))
                link.prepend(QStringLiteral("http://"));
            m_urlLabel->setText(QStringLiteral("<a href=\"%1\">%2</a>")
                                    .arg(link.toHtmlEscaped(), url.toHtmlEscaped()));
        }
    } else {
        m_playersTable->setRowCount(0);
        m_rulesTable->setRowCount(0);
        m_urlLabel->clear();
    }

    m_playersTable->setUpdatesEnabled(true);
    m_rulesTable->setUpdatesEnabled(true);
    m_playersTable->verticalScrollBar()->setValue(playersScroll);
    m_rulesTable->verticalScrollBar()->setValue(rulesScroll);
    m_detailsDirty = false;
}

void MainWindow::updateStatus()
{
    long long totalSlots = 0;
    long long totalPlayers = 0;
    for (const ServerInfo& server : m_servers) {
        totalSlots += server.maxPlayers;
        totalPlayers += server.players;
    }
    statusBar()->showMessage(
        tr("Servers: %1 players, playing on %2 servers. (%3 player slots available)")
            .arg(totalPlayers)
            .arg(m_order.size())
            .arg(totalSlots));
}

void MainWindow::updateActions()
{
    const bool hasSelection = m_selectedServer >= 0;
    const bool favoritesTab = m_tab == TabFavorites;

    m_actConnect->setEnabled(hasSelection);
    m_actRefreshServer->setEnabled(hasSelection);
    m_actCopyInfo->setEnabled(hasSelection);
    m_actProperties->setEnabled(hasSelection);
    m_actAddServer->setEnabled(true);
    m_actDeleteServer->setEnabled(favoritesTab && hasSelection);
    m_actMasterUpdate->setEnabled(!favoritesTab);
}

int MainWindow::findServer(const QString& ip, quint16 port) const
{
    for (int i = 0; i < m_servers.size(); ++i) {
        const ServerInfo& server = m_servers.at(i);
        QString resolved = m_query->resolvedIp(server.address);
        if (resolved.isEmpty())
            resolved = server.address;
        if (resolved == ip && server.port == port)
            return i;
    }
    return -1;
}

void MainWindow::onSelectionChanged()
{
    if (m_updating)
        return;
    const int index = currentServerIndex();
    if (index == m_selectedServer) {
        updateActions();
        return;
    }
    m_selectedServer = index;
    m_chart->clear();
    m_detailsDirty = true;
    applySelectionChange();
}

void MainWindow::onHeaderClicked(int section)
{
    SortField field = SortField::HostName;
    SortDirection first = SortDirection::Up;
    switch (section) {
    case ServerListModel::HostNameColumn:
        field = SortField::HostName;
        first = SortDirection::Up;
        break;
    case ServerListModel::PlayersColumn:
        field = SortField::Players;
        first = SortDirection::Down;
        break;
    case ServerListModel::PingColumn:
        field = SortField::Ping;
        first = SortDirection::Up;
        break;
    case ServerListModel::ModeColumn:
        field = SortField::Mode;
        first = SortDirection::Up;
        break;
    case ServerListModel::LanguageColumn:
        field = SortField::Map;
        first = SortDirection::Up;
        break;
    default:
        return;
    }

    if (field == m_sortField)
        m_sortDirection = m_sortDirection == SortDirection::Up ? SortDirection::Down : SortDirection::Up;
    else {
        m_sortField = field;
        m_sortDirection = first;
    }
    m_sortDirty = true;
    m_serverView->horizontalHeader()->setSortIndicator(
        section, m_sortDirection == SortDirection::Up ? Qt::AscendingOrder : Qt::DescendingOrder);
    updateServers();
}

void MainWindow::refreshSelectedServer()
{
    if (m_selectedServer < 0 || m_selectedServer >= m_servers.size())
        return;
    const ServerInfo& server = m_servers.at(m_selectedServer);
    m_query->query(server.address, server.port, server.tag != 0 ? server.tag : quint16(server.port),
                   true, true, true, true);
}

void MainWindow::enqueueServer(const ServerInfo& server)
{
    QueryTarget target;
    target.host = server.address;
    target.port = server.port;
    target.tag = server.tag != 0 ? server.tag : quint16(server.port);
    m_queryQueue.enqueue(target);
}

void MainWindow::enqueueAllServers()
{
    for (const ServerInfo& server : m_servers)
        enqueueServer(server);
}

void MainWindow::onQueryResult(const QueryResult& result)
{
    const int index = findServer(result.ip, result.sourcePort);
    if (index < 0)
        return;

    ServerInfo& server = m_servers[index];
    if (server.tag != 0 && server.tag != result.tag)
        return;

    const bool selected = index == m_selectedServer;
    switch (result.kind) {
    case QueryResult::PingKind:
        server.ping = qBound(0, result.ping, 60000);
        if (selected)
            m_chart->addPing(qMax(1, server.ping));
        break;
    case QueryResult::InfoKind:
        server.passworded = result.passworded;
        server.players = result.players;
        server.maxPlayers = result.maxPlayers;
        server.hostName = result.hostName;
        server.mode = result.mode;
        server.map = result.map;
        if (selected)
            m_detailsDirty = true;
        m_query->query(server.address, server.port,
                       server.tag != 0 ? server.tag : quint16(server.port),
                       true, false, false, false);
        break;
    case QueryResult::PlayersKind:
        server.players = int(result.playerList.size());
        server.playerList = result.playerList;
        if (selected)
            m_detailsDirty = true;
        break;
    case QueryResult::RulesKind:
        server.ruleList = result.ruleList;
        if (selected)
            m_detailsDirty = true;
        break;
    }

    m_model->refresh();

    if (selected) {
        updateInfoLabels();
        if (m_detailsDirty)
            updateDetails();
        updateActions();
    }

    if (m_queryQueue.isEmpty())
        updateServers();
    else
        updateStatus();
}

void MainWindow::onQueueTimer()
{
    if (m_queryQueue.isEmpty())
        return;
    const QueryTarget target = m_queryQueue.dequeue();
    // Favorites are queried with a ping at the same time: if the info packet is
    // lost the server still gets its ping displayed.  The big master list keeps
    // the cheaper info-only query and gets its ping from the info reply.
    m_query->query(target, m_tab == TabFavorites, true, false, false);
}

void MainWindow::onListTimer()
{
    if (!m_queryQueue.isEmpty())
        updateServers();
}

void MainWindow::onPingTimer()
{
    if (m_selectedServer < 0 || m_selectedServer >= m_servers.size())
        return;

    const ServerInfo& server = m_servers.at(m_selectedServer);
    bool fullQuery;
    if (m_pingCounter == 5) {
        m_pingCounter = 0;
        fullQuery = true;
    } else {
        ++m_pingCounter;
        fullQuery = false;
    }
    m_query->query(server.address, server.port,
                   server.tag != 0 ? server.tag : quint16(server.port),
                   true, fullQuery, fullQuery, fullQuery);
}

void MainWindow::connectClicked()
{
    if (m_selectedServer < 0 || m_selectedServer >= m_servers.size())
        return;

    const ServerInfo server = m_servers.at(m_selectedServer);
    QString password = server.serverPassword;
    if (server.passworded) {
        bool ok = false;
        password = dialogs::inputQuery(this, tr("Server Password"),
                                       tr("This server requires a password..."), password, &ok);
        if (!ok)
            return;
    }

    if (!ensureNickname())
        return;

    serverConnect(server.address, server.port, password);
}

void MainWindow::serverConnect(const QString& host, int port, const QString& password)
{
    if (!ensureGameExecutable() || !ensureNickname())
        return;

    QString ip = m_query->resolveSync(host);
    if (ip.isEmpty())
        ip = host;

    QString error;
    if (!util::launchGame(m_gtaExe, ip, port, m_nameEdit->text(), password,
                          m_startWindowed, &error))
        dialogs::showError(this, error);
}

bool MainWindow::ensureNickname()
{
    if (!m_nameEdit->text().isEmpty())
        return true;

    bool ok = false;
    const QString nickname = dialogs::inputQuery(this, tr("Who are you?"),
                                                 tr("Enter your nickname/handle..."), QString(), &ok);
    if (!ok || nickname.isEmpty())
        return false;
    m_nameEdit->setText(nickname);
    return true;
}

bool MainWindow::ensureGameExecutable()
{
#ifndef Q_OS_WIN
    if (m_gtaExe.endsWith(QStringLiteral(".exe"), Qt::CaseInsensitive)) {
        const QString native = util::detectGameExecutable();
        if (!native.isEmpty()) {
            m_gtaExe = native;
            settings::setValue(QStringLiteral("gta_sa_exe"), m_gtaExe);
            return true;
        }
        dialogs::showError(this, tr("On Linux the launcher starts the native gta_sa binary.\n"
                                    "Please select gta_sa instead of gta_sa.exe."));
        // drop it, so the search and the picker below run instead of failing again in launchGame
        m_gtaExe.clear();
        settings::setValue(QStringLiteral("gta_sa_exe"), m_gtaExe);
    }
#endif
    if (util::fileExists(m_gtaExe))
        return true;

    const QString detected = util::detectGameExecutable();
    if (!detected.isEmpty()) {
        m_gtaExe = detected;
        settings::setValue(QStringLiteral("gta_sa_exe"), m_gtaExe);
        return true;
    }

    dialogs::showError(this, tr("GTA: San Andreas executable not found.\n(%1)\n\nPlease locate it now.")
                                 .arg(m_gtaExe.isEmpty() ? tr("not set") : m_gtaExe));
    const QString directory = QFileDialog::getExistingDirectory(
        this, tr("Please locate your GTA: San Andreas installation..."),
        util::extractFilePath(m_gtaExe));
    if (!directory.isEmpty()) {
        const QString executable = util::pickGameExecutable(directory);
        if (!executable.isEmpty()) {
            m_gtaExe = executable;
            settings::setValue(QStringLiteral("gta_sa_exe"), m_gtaExe);
            return true;
        }
    }

    dialogs::showError(this, tr("GTA: San Andreas executable STILL not found.\n(%1)\n\nAborting launch.")
                                 .arg(m_gtaExe.isEmpty() ? tr("not set") : m_gtaExe));
    return false;
}

void MainWindow::addServer(const QString& text)
{
    QString host;
    int port = kDefaultPort;
    parseHostPort(text, host, port);
    if (host.isEmpty())
        return;

    for (const ServerInfo& existing : m_servers) {
        if (existing.address == host && existing.port == port) {
            dialogs::showError(this, tr("This server is already on your list."));
            updateServers();
            return;
        }
    }

    ServerInfo server;
    server.address = host;
    server.port = port;
    server.tag = quint16(port);
    server.ping = kUnknownPing;
    server.hostName = QStringLiteral("(Retrieving info...) ") + util::addrPort(server);
    m_servers.append(server);
    enqueueServer(server);

    m_favoritesChanged = true;
    if (m_tab == TabFavorites)
        saveFavorites();
    updateServers();

    // Select the newly added server and scroll it into view so the ping timer
    // starts refreshing it right away.
    const QString key = util::queryKey(server);
    for (int row = 0; row < m_order.size(); ++row) {
        if (util::queryKey(m_servers.at(m_order.at(row))) == key) {
            const QModelIndex index = m_model->index(row, 0);
            m_serverView->setCurrentIndex(index);
            m_serverView->scrollTo(index);
            break;
        }
    }
}

void MainWindow::addServerClicked()
{
    QString text = QApplication::clipboard()->text().trimmed();
    if (m_tab != TabFavorites) {
        if (m_selectedServer >= 0 && m_selectedServer < m_servers.size())
            text = util::addrPort(m_servers.at(m_selectedServer));
        setTab(TabFavorites);
    }

    bool ok = false;
    text = dialogs::inputQuery(this, tr("Add Server"), tr("Enter new server HOST:PORT..."), text, &ok);
    if (ok && !text.trimmed().isEmpty())
        addServer(text);
}

void MainWindow::deleteServerClicked()
{
    if (m_tab != TabFavorites)
        return;
    if (m_selectedServer < 0 || m_selectedServer >= m_servers.size())
        return;

    const ServerInfo removed = m_servers.at(m_selectedServer);
    m_servers.removeAt(m_selectedServer);
    m_selectedServer = -1;

    QQueue<QueryTarget> remaining;
    while (!m_queryQueue.isEmpty()) {
        const QueryTarget target = m_queryQueue.dequeue();
        if (!(target.host == removed.address && target.port == removed.port))
            remaining.enqueue(target);
    }
    m_queryQueue = remaining;

    m_favoritesChanged = true;
    saveFavorites();
    updateServers();
}

void MainWindow::refreshServerClicked()
{
    refreshSelectedServer();
}

void MainWindow::copyServerInfoClicked()
{
    if (m_selectedServer < 0 || m_selectedServer >= m_servers.size())
        return;
    const ServerInfo& server = m_servers.at(m_selectedServer);
    const QString text = QStringLiteral("HostName: %1\r\nAddress:  %2\r\nPlayers:  %3 / %4\r\nPing:     %5\r\nMode:     %6\r\nLanguage: %7")
                             .arg(server.hostName,
                                  util::addrPort(server),
                                  QString::number(server.players),
                                  QString::number(server.maxPlayers),
                                  server.ping == kUnknownPing ? QStringLiteral("-") : QString::number(server.ping),
                                  server.mode,
                                  server.map);
    QApplication::clipboard()->setText(text);
}

void MainWindow::serverPropertiesClicked()
{
    if (m_selectedServer < 0 || m_selectedServer >= m_servers.size())
        return;

    const int index = m_selectedServer;
    ServerPropertiesDialog dialog(m_servers.at(index), this);
    if (dialog.exec() != QDialog::Accepted)
        return;

    m_servers[index].serverPassword = dialog.serverPassword();
    m_servers[index].rconPassword = dialog.rconPassword();
    m_favoritesChanged = true;
    if (dialog.connectRequested())
        connectClicked();
}

void MainWindow::remoteConsoleClicked()
{
    QString host;
    QString password;
    if (m_selectedServer >= 0 && m_selectedServer < m_servers.size()) {
        host = util::addrPort(m_servers.at(m_selectedServer));
        password = m_servers.at(m_selectedServer).rconPassword;
    }

    RconConfigDialog config(host, password, this);
    if (config.exec() != QDialog::Accepted)
        return;

    if (!m_console) {
        m_console = new RconConsole(config.host(), config.port(), config.password(), this);
        m_console->show();
    } else {
        m_console->connectTo(config.host(), config.port(), config.password());
        m_console->show();
        m_console->raise();
        m_console->activateWindow();
    }
}

void MainWindow::settingsClicked()
{
    SettingsDialog dialog(m_gtaExe, m_modelCache, m_proxy, this);
    const bool accepted = dialog.exec() == QDialog::Accepted;

    // The browse buttons persist their choices immediately, even if the
    // dialog is cancelled (matching the original launcher).
    m_gtaExe = settings::value(QStringLiteral("gta_sa_exe"), m_gtaExe);
    m_modelCache = settings::value(QStringLiteral("model_cache"), m_modelCache);
    m_useSystemProxy = settings::boolValue(QStringLiteral("UseSystemProxy"), false);
    m_startWindowed = settings::boolValue(QStringLiteral("StartWindowed"), false);
    if (accepted) {
        m_proxy = dialog.proxy();
        m_useSystemProxy = dialog.useSystemProxy();
        m_startWindowed = dialog.startWindowed();
    }
}

bool MainWindow::importFavoritesFile(const QString& path, bool addToCurrent, bool reportErrors)
{
    QVector<ServerInfo> loaded;
    if (favorites::load(path, loaded, this, reportErrors) != favorites::LoadStatus::Ok)
        return false;

    if (!addToCurrent) {
        m_updating = true;
        m_model->setOrder({});
        m_servers.clear();
        m_order.clear();
        m_selectedServer = -1;
        m_updating = false;
    }

    for (ServerInfo server : loaded) {
        bool duplicate = false;
        for (const ServerInfo& existing : m_servers) {
            if (existing.address == server.address && existing.port == server.port) {
                duplicate = true;
                break;
            }
        }
        if (duplicate)
            continue;
        if (server.hostName.isEmpty())
            server.hostName = QStringLiteral("(Retrieving info...) ") + util::addrPort(server);
        m_servers.append(server);
        enqueueServer(server);
    }

    updateServers();
    return true;
}

void MainWindow::importFavoritesClicked()
{
    setTab(TabFavorites);

    QFileDialog fileDialog(this, tr("Import Favorites"), util::userFilesPath(),
                           tr("SA-MP Favorites List (*.fav);;All files (*)"));
    fileDialog.setAcceptMode(QFileDialog::AcceptOpen);
    fileDialog.setFileMode(QFileDialog::ExistingFile);
    if (fileDialog.exec() != QDialog::Accepted)
        return;
    const QStringList selected = fileDialog.selectedFiles();
    if (selected.isEmpty())
        return;

    ImportFavoritesDialog modeDialog(this);
    if (modeDialog.exec() != QDialog::Accepted)
        return;

    if (!importFavoritesFile(selected.first(), modeDialog.addToCurrent(), true))
        return;
    saveFavorites();
}

void MainWindow::exportFavoritesClicked()
{
    setTab(TabFavorites);

    QFileDialog fileDialog(this, tr("Export Favorites"), util::userFilesPath(),
                           tr("SA-MP Favorites List (*.fav)"));
    fileDialog.setAcceptMode(QFileDialog::AcceptSave);
    fileDialog.setFileMode(QFileDialog::AnyFile);
    fileDialog.setDefaultSuffix(QStringLiteral("fav"));
    if (fileDialog.exec() != QDialog::Accepted)
        return;
    const QStringList selected = fileDialog.selectedFiles();
    if (selected.isEmpty())
        return;
    const QString path = selected.first();

    if (QFileInfo::exists(path)
        && !dialogs::confirm(this, tr("File '%1' already exists. Overwrite?").arg(path))) {
        return;
    }

    ExportFavoritesDialog optionsDialog(this);
    if (optionsDialog.exec() != QDialog::Accepted)
        return;

    favorites::save(path, m_servers, optionsDialog.includePasswords(), this);
}

void MainWindow::saveFavorites()
{
    const bool saveServerPasswords = settings::boolValue(QStringLiteral("SaveServPasses"), true);
    const bool saveRconPasswords = settings::boolValue(QStringLiteral("SaveRconPasses"), true);
    if (favorites::save(util::userDataPath(), m_servers, saveServerPasswords, saveRconPasswords, this))
        m_favoritesChanged = false;
}

void MainWindow::saveState()
{
    if (m_nameEdit)
        settings::setValue(QStringLiteral("PlayerName"), m_nameEdit->text());
    if (m_tab == TabFavorites && m_favoritesChanged)
        saveFavorites();
}

void MainWindow::closeEvent(QCloseEvent* event)
{
    saveState();
    QMainWindow::closeEvent(event);
}

void MainWindow::clearServerData()
{
    m_updating = true;
    m_model->setOrder({});
    m_servers.clear();
    m_order.clear();
    m_selectedServer = -1;
    m_playersTable->setRowCount(0);
    m_rulesTable->setRowCount(0);
    m_urlLabel->clear();
    m_chart->clear();
    m_infoGroup->setTitle(tr(" Server Info "));
    m_updating = false;
}

void MainWindow::onTabChanged(int index)
{
    tabChanged(index);
}

void MainWindow::setTab(int tab)
{
    if (tab < 0 || tab > 2)
        return;
    if (tab != m_tab)
        m_tabs->setCurrentIndex(tab);
}

void MainWindow::tabChanged(int newTab)
{
    if (newTab == m_tab || newTab < 0 || newTab > 2)
        return;

    if (m_tab == TabFavorites && m_favoritesChanged)
        saveFavorites();

    m_queryQueue.clear();
    clearServerData();
    m_query->clearCache();
    m_pingCounter = 0;
    m_sortDirty = false;
    m_detailsDirty = true;
    m_tab = newTab;

    if (newTab == TabFavorites && QFileInfo::exists(util::userDataPath()))
        importFavoritesFile(util::userDataPath(), false, false);

    updateServers();
    updateActions();

    if (newTab != TabFavorites)
        masterServerUpdateClicked();
    else
        m_serverView->setFocus();
}

void MainWindow::toggleFilterPanel()
{
    m_actViewFilter->setChecked(!m_actViewFilter->isChecked());
}

void MainWindow::masterServerUpdateClicked()
{
    if (m_tab == TabFavorites)
        return;
    if (m_master->isBusy())
        return;

    if (!m_masterProgress) {
        auto* progress = new QProgressDialog(tr("Retrieving list from master server..."),
                                             QString(), 0, 0, this);
        progress->setWindowTitle(tr("Master Server Update"));
        progress->setWindowModality(Qt::ApplicationModal);
        progress->setCancelButton(nullptr);
        progress->setMinimumDuration(0);
        progress->setMinimumWidth(460);
        progress->setAutoClose(false);
        progress->setAutoReset(false);
        m_masterProgress = progress;
        progress->show();
    }

    m_master->fetch(m_proxy, m_useSystemProxy, m_tab == TabHosted);
}

void MainWindow::finishMasterProgress()
{
    if (!m_masterProgress)
        return;
    m_masterProgress->close();
    m_masterProgress->deleteLater();
    m_masterProgress = nullptr;
}

void MainWindow::onMasterFinished(bool ok, const QVector<ServerInfo>& servers)
{
    finishMasterProgress();

    if (!ok) {
        const QString detail = m_master->lastError();
        QMessageBox::warning(this, tr("Master Server Update"),
                             detail.isEmpty()
                                 ? tr("Unable to retrieve the server list from the master server.")
                                 : tr("Unable to retrieve the server list from the master server.\n\n%1")
                                       .arg(detail));
        return;
    }
    if (m_tab == TabFavorites)
        return;

    m_updating = true;
    m_model->setOrder({});
    m_servers = servers;
    m_order.clear();
    m_queryQueue.clear();
    m_selectedServer = -1;
    m_detailsDirty = true;
    m_updating = false;

    m_query->clearCache();
    enqueueAllServers();
    updateServers();
    m_serverView->setFocus();
}

void MainWindow::showServersMenu(const QPoint& globalPosition)
{
    if (m_selectedServer < 0)
        return;

    QMenu menu(this);
    QAction* connectAction = menu.addAction(util::icon(util::IcConnect), tr("Connect"));
    connect(connectAction, &QAction::triggered, this, &MainWindow::connectClicked);
    menu.addSeparator();

    QAction* addAction = menu.addAction(util::icon(util::IcAddServer), tr("Add to Favorites"));
    connect(addAction, &QAction::triggered, this, &MainWindow::addServerClicked);
    if (m_tab == TabFavorites) {
        QAction* deleteAction = menu.addAction(util::icon(util::IcDeleteServer), tr("Delete Server"));
        connect(deleteAction, &QAction::triggered, this, &MainWindow::deleteServerClicked);
    }
    QAction* refreshAction = menu.addAction(util::icon(util::IcRefresh), tr("Refresh Server"));
    connect(refreshAction, &QAction::triggered, this, &MainWindow::refreshServerClicked);
    menu.addSeparator();

    QAction* copyAction = menu.addAction(util::icon(util::IcCopyInfo), tr("Copy Server Info"));
    connect(copyAction, &QAction::triggered, this, &MainWindow::copyServerInfoClicked);
    QAction* propertiesAction = menu.addAction(util::icon(util::IcProperties), tr("Server Properties"));
    connect(propertiesAction, &QAction::triggered, this, &MainWindow::serverPropertiesClicked);
    menu.addSeparator();

    QAction* rconAction = menu.addAction(util::icon(util::IcConsole), tr("Remote Console"));
    connect(rconAction, &QAction::triggered, this, &MainWindow::remoteConsoleClicked);

    menu.exec(globalPosition);
}

bool MainWindow::handleCommandLine(const QStringList& arguments)
{
    if (arguments.size() < 2)
        return true;

    const QString first = arguments.at(1);
    const QString password = arguments.size() > 2 ? arguments.at(2) : QString();

    QString host;
    int port = kDefaultPort;

    if (first.startsWith(QStringLiteral("samp://"), Qt::CaseInsensitive)) {
        QString full = first;
        int position = 0;
        while ((position = full.indexOf(QStringLiteral("samp://"), 0, Qt::CaseInsensitive)) >= 0)
            full.remove(position, 7);
        full.remove(QLatin1Char('/'));
        parseHostPort(full, host, port);

        WebRunDialog dialog(tr("Do you want to add %1:%2 to your favorites\nor play on this server now?")
                                .arg(host)
                                .arg(port),
                            this);
        switch (dialog.exec()) {
        case WebRunDialog::Play:
            serverConnect(host, port, password);
            return false;
        case WebRunDialog::AddToFavorites: {
            if (!util::acquireSingleInstance()) {
                QMessageBox::critical(this, tr("SA-MP Error"),
                                      tr("SA:MP is already running.\n\nYou can only run one instance at a time."));
                return false;
            }
            setTab(TabFavorites);
            bool ok = false;
            const QString text = dialogs::inputQuery(
                this, tr("Add Server"), tr("Enter new server HOST:PORT..."),
                QStringLiteral("%1:%2").arg(host).arg(port), &ok);
            if (ok && !text.trimmed().isEmpty())
                addServer(text);
            return true;
        }
        default:
            return true;
        }
    }

    parseHostPort(first, host, port);
    serverConnect(host, port, password);
    return false;
}

void MainWindow::parseHostPort(const QString& text, QString& host, int& port)
{
    const QString value = text.trimmed();
    const int colon = value.indexOf(QLatin1Char(':'));
    if (colon >= 0) {
        host = value.left(colon).trimmed();
        bool ok = false;
        const int parsed = value.mid(colon + 1, 5).toInt(&ok);
        port = ok && parsed > 0 && parsed <= 65535 ? parsed : kDefaultPort;
    } else {
        host = value;
        port = kDefaultPort;
    }
}
