#include "dialogs.h"

#include <QCheckBox>
#include <QFileDialog>
#include <QFont>
#include <QGridLayout>
#include <QGroupBox>
#include <QHBoxLayout>
#include <QInputDialog>
#include <QLabel>
#include <QLineEdit>
#include <QMessageBox>
#include <QMouseEvent>
#include <QPainter>
#include <QPushButton>
#include <QRadioButton>
#include <QRegularExpression>
#include <QRegularExpressionValidator>
#include <QTimer>
#include <QVBoxLayout>
#include <QWidget>

#include "settings.h"
#include "util.h"

namespace {

QLabel* captionLabel(const QString& text)
{
    return new QLabel(text);
}

QLabel* valueLabel(const QString& text)
{
    auto* label = new QLabel(text);
    QFont font = label->font();
    font.setBold(true);
    label->setFont(font);
    label->setTextInteractionFlags(Qt::TextSelectableByMouse);
    return label;
}

QPoint eventPosition(QMouseEvent* event)
{
#if QT_VERSION >= QT_VERSION_CHECK(6, 0, 0)
    return event->position().toPoint();
#else
    return event->pos();
#endif
}

} // namespace

namespace dialogs {

QString inputQuery(QWidget* parent, const QString& title, const QString& prompt,
                   const QString& value, bool* ok)
{
    QInputDialog dialog(parent);
    dialog.setWindowTitle(title);
    dialog.setLabelText(prompt);
    dialog.setInputMode(QInputDialog::TextInput);
    dialog.setTextValue(value);
    if (auto* edit = dialog.findChild<QLineEdit*>())
        edit->setMaxLength(255);
    const bool accepted = dialog.exec() == QDialog::Accepted;
    if (ok)
        *ok = accepted;
    return accepted ? dialog.textValue() : value;
}

void showError(QWidget* parent, const QString& text)
{
    QMessageBox::critical(parent, QStringLiteral("SA-MP Error"), text);
}

void showInfo(QWidget* parent, const QString& text)
{
    QMessageBox::information(parent, QStringLiteral("SA-MP 0.3"), text);
}

bool confirm(QWidget* parent, const QString& text)
{
    return QMessageBox::question(parent, QStringLiteral("SA-MP 0.3"), text,
                                 QMessageBox::Yes | QMessageBox::No) == QMessageBox::Yes;
}

} // namespace dialogs

AboutDialog::AboutDialog(QWidget* parent)
    : QDialog(parent)
{
    setWindowTitle(QStringLiteral("About SA-MP"));
    setFixedSize(350, 246);
    setSizeGripEnabled(false);

    const QColor titleColor(255, 128, 0);
    const QColor nameColor(255, 255, 255);
    const QColor urlColor(255, 170, 0);

    const auto addLine = [this](const QString& text, const QColor& color, bool bold) {
        CreditLine line;
        line.text = text;
        line.color = color;
        line.bold = bold;
        m_lines.append(line);
    };
    const auto addSpacers = [this](int count) {
        for (int i = 0; i < count; ++i) {
            CreditLine line;
            line.spacer = true;
            m_lines.append(line);
        }
    };

    addLine(QStringLiteral("San Andreas"), nameColor, true);
    addLine(QStringLiteral("Multiplayer"), titleColor, true);
    addSpacers(2);
    addLine(QStringLiteral("Coding:"), titleColor, true);
    addSpacers(1);
    addLine(QStringLiteral("Kalcor"), nameColor, false);
    addLine(QStringLiteral("spookie"), nameColor, false);
    addSpacers(2);
    addLine(QStringLiteral("Past coders:"), titleColor, true);
    addSpacers(1);
    addLine(QStringLiteral("Y_Less"), nameColor, false);
    addSpacers(2);
    addLine(QStringLiteral("Beta Testing:"), titleColor, true);
    addSpacers(1);
    addLine(QStringLiteral("BlueG, cessil, CrazyBob"), nameColor, false);
    addLine(QStringLiteral("DamianC, dugi, d0"), nameColor, false);
    addLine(QStringLiteral("Jay, JernejL, kaisersouse"), nameColor, false);
    addLine(QStringLiteral("KingJ, Matite, Mmartin"), nameColor, false);
    addLine(QStringLiteral("RayW, Si|ent, Wicko"), nameColor, false);
    addSpacers(12);
    addLine(QStringLiteral("www.sa-mp.com"), urlColor, true);
    addSpacers(20);

    m_timer = new QTimer(this);
    m_timer->setInterval(30);
    connect(m_timer, &QTimer::timeout, this, [this] {
        m_rollY -= 2;
        if (m_rollY < -(m_lines.size() * 20 + 50))
            m_rollY = 300;
        update();
    });
}

void AboutDialog::showEvent(QShowEvent* event)
{
    m_rollY = 300;
    m_timer->start();
    QDialog::showEvent(event);
}

void AboutDialog::hideEvent(QHideEvent* event)
{
    m_timer->stop();
    QDialog::hideEvent(event);
}

void AboutDialog::paintEvent(QPaintEvent*)
{
    QPainter painter(this);
    painter.fillRect(rect(), QColor(128, 128, 128));
    const QRect inner = rect().adjusted(2, 2, -2, -2);
    painter.fillRect(inner, Qt::black);
    painter.setClipRect(inner);

    QFont normal(QStringLiteral("Arial"));
    normal.setPixelSize(18);
    QFont bold = normal;
    bold.setBold(true);

    for (int i = 0; i < m_lines.size(); ++i) {
        const CreditLine& line = m_lines.at(i);
        if (line.spacer || line.text.isEmpty())
            continue;
        const int y = inner.top() + m_rollY + i * 20;
        if (y < inner.top() - 24 || y > inner.bottom())
            continue;
        painter.setFont(line.bold ? bold : normal);
        painter.setPen(line.color);
        painter.drawText(QRect(inner.left(), y, inner.width(), 24),
                         Qt::AlignHCenter | Qt::AlignTop | Qt::TextSingleLine, line.text);
    }
}

void AboutDialog::mousePressEvent(QMouseEvent* event)
{
    if (event->button() == Qt::LeftButton) {
        m_pressed = true;
        event->accept();
        return;
    }
    QDialog::mousePressEvent(event);
}

void AboutDialog::mouseReleaseEvent(QMouseEvent* event)
{
    if (event->button() == Qt::LeftButton && m_pressed) {
        m_pressed = false;
        if (rect().contains(eventPosition(event)))
            accept();
        event->accept();
        return;
    }
    QDialog::mouseReleaseEvent(event);
}

ServerPropertiesDialog::ServerPropertiesDialog(const ServerInfo& server, QWidget* parent)
    : QDialog(parent)
{
    setWindowTitle(QStringLiteral("Server Properties - ( Just click \"Connect\"! )"));
    // the original form is a fixed 278x227 client area with absolute rows
    setFixedSize(278, 227);

    QFont titleFont = font();
    titleFont.setBold(true);
    titleFont.setPixelSize(13);

    auto* title = new QLabel(server.hostName, this);
    title->setFont(titleFont);
    title->setAlignment(Qt::AlignCenter);
    title->setWordWrap(false);
    title->setGeometry(16, 8, 251, 16);

    const auto addCaption = [this](const QString& text, int x, int y, int width) {
        QLabel* label = captionLabel(text);
        label->setParent(this);
        label->setGeometry(x, y, width, 16);
    };
    const auto addValue = [this](const QString& text, int x, int y, int width) {
        QLabel* label = valueLabel(text);
        label->setParent(this);
        label->setGeometry(x, y, width, 16);
    };

    addCaption(QStringLiteral("Address:"), 16, 40, 56);
    addCaption(QStringLiteral("Players:"), 16, 56, 56);
    addCaption(QStringLiteral("Ping:"), 16, 72, 56);
    addCaption(QStringLiteral("Mode:"), 16, 88, 56);
    addCaption(QStringLiteral("Language:"), 16, 104, 56);
    addCaption(QStringLiteral("Server Password:"), 16, 136, 105);
    addCaption(QStringLiteral("RCON Password:"), 16, 160, 105);

    auto* address = new QLineEdit(util::addrPort(server), this);
    address->setReadOnly(true);
    QFont addressFont = address->font();
    addressFont.setBold(true);
    address->setFont(addressFont);
    address->setGeometry(80, 36, 185, 20);

    addValue(QStringLiteral("%1 / %2").arg(server.players).arg(server.maxPlayers), 80, 56, 185);
    addValue(server.ping == kUnknownPing ? QStringLiteral("-") : QString::number(server.ping),
             80, 72, 185);
    addValue(server.mode, 80, 88, 185);
    addValue(server.map, 80, 104, 185);

    m_serverPassword = new QLineEdit(server.serverPassword, this);
    m_serverPassword->setEchoMode(QLineEdit::Password);
    m_serverPassword->setEnabled(server.passworded);
    m_serverPassword->setGeometry(128, 133, 139, 20);

    m_rconPassword = new QLineEdit(server.rconPassword, this);
    m_rconPassword->setEchoMode(QLineEdit::Password);
    m_rconPassword->setGeometry(128, 157, 139, 20);

    auto* connectButton = new QPushButton(QStringLiteral("Connect"), this);
    connectButton->setDefault(true);
    connectButton->setGeometry(16, 192, 75, 25);
    auto* saveButton = new QPushButton(QStringLiteral("Save"), this);
    saveButton->setGeometry(112, 192, 75, 25);
    auto* cancelButton = new QPushButton(QStringLiteral("Cancel"), this);
    cancelButton->setGeometry(192, 192, 75, 25);

    connect(connectButton, &QPushButton::clicked, this, [this] {
        m_connectRequested = true;
        accept();
    });
    connect(saveButton, &QPushButton::clicked, this, &QDialog::accept);
    connect(cancelButton, &QPushButton::clicked, this, &QDialog::reject);
}

QString ServerPropertiesDialog::serverPassword() const
{
    return m_serverPassword ? m_serverPassword->text() : QString();
}

QString ServerPropertiesDialog::rconPassword() const
{
    return m_rconPassword ? m_rconPassword->text() : QString();
}

SettingsDialog::SettingsDialog(const QString& gameExecutable, const QString& modelCache,
                               const QString& proxy, QWidget* parent)
    : QDialog(parent)
{
    setWindowTitle(QStringLiteral("Settings"));

    auto* layout = new QVBoxLayout(this);

    auto* group = new QGroupBox(QStringLiteral(" Passwords "));
    auto* groupLayout = new QVBoxLayout(group);
    m_saveServerPasswords = new QCheckBox(QStringLiteral("Auto-Save Server Passwords"));
    m_saveRconPasswords = new QCheckBox(QStringLiteral("Auto-Save Rcon Passwords"));
    m_saveServerPasswords->setChecked(settings::boolValue(QStringLiteral("SaveServPasses")));
    m_saveRconPasswords->setChecked(settings::boolValue(QStringLiteral("SaveRconPasses")));
    groupLayout->addWidget(m_saveServerPasswords);
    groupLayout->addWidget(m_saveRconPasswords);
    layout->addWidget(group);

    auto* grid = new QGridLayout;
    grid->setHorizontalSpacing(6);
    grid->setVerticalSpacing(5);

    auto addFileRow = [&](int row, const QString& caption, QLineEdit*& edit) {
        grid->addWidget(captionLabel(caption), row, 0, 1, 2);
        edit = new QLineEdit;
        edit->setReadOnly(true);
        grid->addWidget(edit, row + 1, 0);
        auto* browse = new QPushButton(QStringLiteral("Browse..."));
        grid->addWidget(browse, row + 1, 1);
        return browse;
    };

    QPushButton* browseGame = addFileRow(0, QStringLiteral("San Andreas Installation Location:"), m_gamePath);
    QPushButton* browseCache = addFileRow(2, QStringLiteral("Model Cache Location:"), m_cachePath);
    m_gamePath->setText(gameExecutable);
    m_cachePath->setText(modelCache);

    grid->addWidget(captionLabel(QStringLiteral("Download Proxy: (http://,https://,socks5://)")), 4, 0, 1, 2);
    m_proxy = new QLineEdit(proxy);
    m_proxy->setMaxLength(64);
    m_proxy->setPlaceholderText(QStringLiteral("http://127.0.0.1:8080"));
    m_proxy->setToolTip(QStringLiteral(
        "Optional HTTP/SOCKS5 proxy used only for downloading the master server "
        "list. Leave empty to connect directly or to use the system proxy."));
    grid->addWidget(m_proxy, 5, 0, 1, 2);

    m_useSystemProxy = new QCheckBox(QStringLiteral("Prefer system proxy for master list"));
    m_useSystemProxy->setChecked(settings::boolValue(QStringLiteral("UseSystemProxy"), false));
    m_useSystemProxy->setToolTip(QStringLiteral(
        "When unchecked, the launcher tries a direct connection through the default "
        "OS route (for example a TUN interface) and falls back to the system proxy "
        "if the master server cannot be reached. Server queries and RCON are raw "
        "UDP and never use a proxy."));
    grid->addWidget(m_useSystemProxy, 6, 0, 1, 2);

    m_startWindowed = new QCheckBox(QStringLiteral("Start windowed (-w)"));
    m_startWindowed->setChecked(settings::boolValue(QStringLiteral("StartWindowed"), false));
    m_startWindowed->setToolTip(QStringLiteral(
        "Pass -w to the game so it starts in windowed mode."));
    grid->addWidget(m_startWindowed, 7, 0, 1, 2);
    layout->addLayout(grid);

    auto* buttons = new QHBoxLayout;
    buttons->addStretch(1);
    auto* saveButton = new QPushButton(QStringLiteral("Save"));
    saveButton->setDefault(true);
    auto* cancelButton = new QPushButton(QStringLiteral("Cancel"));
    buttons->addWidget(saveButton);
    buttons->addWidget(cancelButton);
    layout->addLayout(buttons);

    connect(browseGame, &QPushButton::clicked, this, [this] {
        const QString start = util::extractFilePath(m_gamePath->text());
        const QString directory = QFileDialog::getExistingDirectory(
            this, QStringLiteral("Please locate your GTA: San Andreas installation..."), start);
        if (directory.isEmpty())
            return;
        const QString executable = util::pickGameExecutable(directory);
        if (executable.isEmpty()) {
#ifdef Q_OS_WIN
            const QString wanted = QStringLiteral("gta_sa.exe");
#else
            const QString wanted = QStringLiteral("gta_sa");
#endif
            QMessageBox::warning(this, QStringLiteral("Settings"),
                                 QStringLiteral("%1 was not found in the selected folder.").arg(wanted));
            return;
        }
        m_gamePath->setText(executable);
        settings::setValue(QStringLiteral("gta_sa_exe"), executable);
    });

    connect(browseCache, &QPushButton::clicked, this, [this] {
        const QString directory = QFileDialog::getExistingDirectory(
            this, QStringLiteral("Please locate your model cache..."), m_cachePath->text());
        if (directory.isEmpty())
            return;
        m_cachePath->setText(directory);
        settings::setValue(QStringLiteral("model_cache"), directory);
    });

    connect(saveButton, &QPushButton::clicked, this, [this] {
        settings::setBool(QStringLiteral("SaveServPasses"), m_saveServerPasswords->isChecked());
        settings::setBool(QStringLiteral("SaveRconPasses"), m_saveRconPasswords->isChecked());
        settings::setValue(QStringLiteral("artwork_proxy"), m_proxy->text().trimmed());
        settings::setBool(QStringLiteral("UseSystemProxy"), m_useSystemProxy->isChecked());
        settings::setBool(QStringLiteral("StartWindowed"), m_startWindowed->isChecked());
        accept();
    });
    connect(cancelButton, &QPushButton::clicked, this, &QDialog::reject);

    setMinimumWidth(430);
}

QString SettingsDialog::gameExecutable() const
{
    return m_gamePath ? m_gamePath->text() : QString();
}

QString SettingsDialog::modelCache() const
{
    return m_cachePath ? m_cachePath->text() : QString();
}

QString SettingsDialog::proxy() const
{
    return m_proxy ? m_proxy->text().trimmed() : QString();
}

bool SettingsDialog::useSystemProxy() const
{
    return m_useSystemProxy && m_useSystemProxy->isChecked();
}

bool SettingsDialog::startWindowed() const
{
    return m_startWindowed && m_startWindowed->isChecked();
}

ImportFavoritesDialog::ImportFavoritesDialog(QWidget* parent)
    : QDialog(parent)
{
    setWindowTitle(QStringLiteral("Import Favorites"));
    auto* layout = new QVBoxLayout(this);
    m_add = new QRadioButton(QStringLiteral("Add to current favorites"));
    auto* replace = new QRadioButton(QStringLiteral("Replace current favorites"));
    m_add->setChecked(true);
    layout->addWidget(m_add);
    layout->addWidget(replace);

    auto* buttons = new QHBoxLayout;
    buttons->addStretch(1);
    auto* okButton = new QPushButton(QStringLiteral("OK"));
    okButton->setDefault(true);
    auto* cancelButton = new QPushButton(QStringLiteral("Cancel"));
    buttons->addWidget(okButton);
    buttons->addWidget(cancelButton);
    layout->addLayout(buttons);

    connect(okButton, &QPushButton::clicked, this, &QDialog::accept);
    connect(cancelButton, &QPushButton::clicked, this, &QDialog::reject);
    setMinimumWidth(280);
}

bool ImportFavoritesDialog::addToCurrent() const
{
    return m_add && m_add->isChecked();
}

ExportFavoritesDialog::ExportFavoritesDialog(QWidget* parent)
    : QDialog(parent)
{
    setWindowTitle(QStringLiteral("Export Favorites"));
    auto* layout = new QVBoxLayout(this);
    m_include = new QCheckBox(QStringLiteral("Include Saved Passwords"));
    layout->addWidget(m_include);

    auto* buttons = new QHBoxLayout;
    buttons->addStretch(1);
    auto* okButton = new QPushButton(QStringLiteral("OK"));
    okButton->setDefault(true);
    auto* cancelButton = new QPushButton(QStringLiteral("Cancel"));
    buttons->addWidget(okButton);
    buttons->addWidget(cancelButton);
    layout->addLayout(buttons);

    connect(okButton, &QPushButton::clicked, this, &QDialog::accept);
    connect(cancelButton, &QPushButton::clicked, this, &QDialog::reject);
    setMinimumWidth(280);
}

bool ExportFavoritesDialog::includePasswords() const
{
    return m_include && m_include->isChecked();
}

WebRunDialog::WebRunDialog(const QString& text, QWidget* parent)
    : QDialog(parent)
{
    setWindowTitle(QStringLiteral("SA-MP URL"));
    auto* layout = new QVBoxLayout(this);
    auto* label = new QLabel(text);
    label->setWordWrap(true);
    layout->addWidget(label);

    auto* buttons = new QHBoxLayout;
    auto* playButton = new QPushButton(QStringLiteral("Play"));
    playButton->setDefault(true);
    auto* addButton = new QPushButton(QStringLiteral("Add to Favorites."));
    auto* cancelButton = new QPushButton(QStringLiteral("Cancel"));
    buttons->addWidget(playButton);
    buttons->addWidget(addButton);
    buttons->addWidget(cancelButton);
    layout->addLayout(buttons);

    connect(playButton, &QPushButton::clicked, this, [this] { done(Play); });
    connect(addButton, &QPushButton::clicked, this, [this] { done(AddToFavorites); });
    connect(cancelButton, &QPushButton::clicked, this, [this] { done(Cancelled); });
    setMinimumWidth(400);
}

RconConfigDialog::RconConfigDialog(const QString& defaultHost, const QString& defaultPassword,
                                   QWidget* parent)
    : QDialog(parent)
{
    setWindowTitle(QStringLiteral("Remote Console Config"));

    auto* layout = new QGridLayout(this);
    layout->setHorizontalSpacing(6);
    layout->setVerticalSpacing(8);

    m_host = new QLineEdit(defaultHost);
    m_host->setValidator(new QRegularExpressionValidator(
        QRegularExpression(QStringLiteral("[A-Za-z0-9._:\\-]*")), m_host));
    m_password = new QLineEdit(defaultPassword);
    m_password->setEchoMode(QLineEdit::Password);

    layout->addWidget(captionLabel(QStringLiteral("Host:Port -")), 0, 0);
    layout->addWidget(m_host, 0, 1);
    layout->addWidget(captionLabel(QStringLiteral("Password -")), 1, 0);
    layout->addWidget(m_password, 1, 1);

    auto* connectButton = new QPushButton(QStringLiteral("Connect"));
    connectButton->setDefault(true);
    auto* cancelButton = new QPushButton(QStringLiteral("Cancel"));
    layout->addWidget(connectButton, 2, 1, Qt::AlignRight);
    layout->addWidget(cancelButton, 2, 2, Qt::AlignRight);

    const auto updateEnabled = [connectButton, this] {
        connectButton->setEnabled(!m_host->text().trimmed().isEmpty()
                                  && !m_password->text().isEmpty());
    };
    connect(m_host, &QLineEdit::textChanged, this, [updateEnabled] { updateEnabled(); });
    connect(m_password, &QLineEdit::textChanged, this, [updateEnabled] { updateEnabled(); });
    updateEnabled();

    connect(connectButton, &QPushButton::clicked, this, &RconConfigDialog::accept);
    connect(cancelButton, &QPushButton::clicked, this, &QDialog::reject);
    setMinimumWidth(300);
}

QString RconConfigDialog::password() const
{
    return m_password ? m_password->text() : QString();
}

void RconConfigDialog::accept()
{
    const QString text = m_host->text().trimmed();
    const int colon = text.indexOf(QLatin1Char(':'));
    const QString host = colon >= 0 ? text.left(colon) : text;
    const QString portText = colon >= 0 ? text.mid(colon + 1) : QString();

    if (host.isEmpty()) {
        QMessageBox::warning(this, QStringLiteral("Remote Console"),
                             QStringLiteral("Please enter a server host."));
        return;
    }

    bool portOk = true;
    const int port = portText.isEmpty() ? kRconDefaultPort : portText.toInt(&portOk);
    if (!portOk || port <= 0 || port > 65535) {
        QMessageBox::warning(this, QStringLiteral("Remote Console"),
                             QStringLiteral("Please enter a valid port."));
        return;
    }

    m_hostName = host;
    m_port = port;
    QDialog::accept();
}
