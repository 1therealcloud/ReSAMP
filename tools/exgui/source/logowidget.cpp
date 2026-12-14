#include "logowidget.h"

#include <QMouseEvent>
#include <QPainter>

#include "util.h"

LogoWidget::LogoWidget(QWidget* parent)
    : QWidget(parent)
{
    setFixedSize(57, 26);
    setCursor(Qt::PointingHandCursor);
    setToolTip(tr("About SA-MP"));
}

QSize LogoWidget::sizeHint() const
{
    return QSize(57, 26);
}

void LogoWidget::paintEvent(QPaintEvent*)
{
    QPainter painter(this);
    const QPixmap logo = util::logoPixmap();
    if (logo.isNull())
        return;
    const int x = (width() - logo.width()) / 2;
    const int y = (height() - logo.height()) / 2;
    painter.drawPixmap(x, y, logo);
}

void LogoWidget::mousePressEvent(QMouseEvent* event)
{
    if (event->button() == Qt::LeftButton) {
        m_pressed = true;
        event->accept();
        return;
    }
    QWidget::mousePressEvent(event);
}

void LogoWidget::mouseReleaseEvent(QMouseEvent* event)
{
    if (event->button() == Qt::LeftButton && m_pressed) {
        m_pressed = false;
        if (rect().contains(event->pos()))
            emit clicked();
        event->accept();
        return;
    }
    QWidget::mouseReleaseEvent(event);
}
