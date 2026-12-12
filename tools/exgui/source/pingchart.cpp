#include "pingchart.h"

#include <QFontMetrics>
#include <QMouseEvent>
#include <QPainter>
#include <QPolygonF>

PingChart::PingChart(QWidget* parent)
    : QWidget(parent)
{
    setSizePolicy(QSizePolicy::Expanding, QSizePolicy::Preferred);
    setMinimumSize(80, 50);
}

void PingChart::addPing(double value)
{
    m_values.append(value);
    while (m_values.size() > 61)
        m_values.removeFirst();
    double maximum = 0;
    for (double sample : m_values)
        maximum = qMax(maximum, sample);
    m_max = maximum > 0 ? maximum / 2 * 3 : 50;
    update();
}

void PingChart::clear()
{
    m_values.clear();
    m_max = 50;
    update();
}

QSize PingChart::sizeHint() const
{
    return QSize(220, 73);
}

QSize PingChart::minimumSizeHint() const
{
    return QSize(80, 50);
}

void PingChart::paintEvent(QPaintEvent*)
{
    QPainter painter(this);
    painter.fillRect(rect(), palette().color(QPalette::Window));

    const int w = width();
    const int h = height();
    if (w < 60 || h < 50)
        return;

    QFont font = painter.font();
    font.setPixelSize(10);
    painter.setFont(font);
    const QFontMetrics metrics(font);

    const double maximum = m_max > 0 ? m_max : 50;
    const int top = h * 4 / 100;
    const int bottom = h - h * 4 / 100;
    const int axisLength = (bottom - top) * 97 / 100;
    const auto yOf = [&](double value) {
        return top + axisLength - int(value / maximum * axisLength);
    };

    // Pick a "nice" step (1, 2 or 5 times a power of ten) so the labels fit.
    double step = 1;
    for (double base = 1; base < 1e7; base *= 10) {
        bool done = false;
        for (double factor : {1.0, 2.0, 5.0}) {
            step = base * factor;
            if (step / maximum * axisLength >= metrics.height() * 1.3) {
                done = true;
                break;
            }
        }
        if (done)
            break;
    }

    const auto labelFor = [](double value) {
        return QString::number(value, 'g', 6);
    };
    int labelWidth = 0;
    for (double value = 0; value <= maximum + 1e-9; value += step)
        labelWidth = qMax(labelWidth, metrics.horizontalAdvance(labelFor(value)));

    const int tick = 6;
    const int minorTick = 3;
    int left = 2 + metrics.height() + 4 + labelWidth + 2 + tick;
    const int right = w - w * 3 / 100;
    const int gap = (right - left) * 2 / 100;
    left += gap;
    if (right - left < 12)
        return;

    const QRect plot(left, top, right - left, bottom - top);
    painter.fillRect(plot, Qt::black);

    const QColor textColor = palette().color(QPalette::WindowText);
    const QColor tickColor(128, 128, 128);
    const QColor minorColor(111, 111, 111);

    for (double value = 0; value <= maximum + 1e-9; value += step) {
        const int y = yOf(value);

        painter.setPen(textColor);
        const QRect labelRect(0, y - metrics.height() / 2, left - tick - 1, metrics.height());
        painter.drawText(labelRect, Qt::AlignRight | Qt::AlignVCenter, labelFor(value));

        painter.setPen(tickColor);
        painter.drawLine(left - tick, y, left, y);

        const double minor = value + step / 2;
        if (minor < maximum) {
            const int minorY = yOf(minor);
            QPen dotted(minorColor);
            dotted.setStyle(Qt::DotLine);
            painter.setPen(dotted);
            painter.drawLine(left - minorTick, minorY, left, minorY);
            painter.drawLine(plot.left(), minorY, plot.right(), minorY);
        }
    }

    // Rotated "Ping" caption on the left hand side.
    painter.save();
    painter.setPen(textColor);
    painter.translate(metrics.height() / 2 + 2, (top + bottom) / 2);
    painter.rotate(-90);
    painter.drawText(QRect(-100, -metrics.height() / 2, 200, metrics.height()),
                     Qt::AlignCenter, QStringLiteral("Ping"));
    painter.restore();

    if (!m_values.isEmpty()) {
        painter.save();
        painter.setClipRect(plot);
        QPen linePen(QColor(255, 128, 0));
        linePen.setWidth(2);
        painter.setPen(linePen);
        QPolygonF points;
        for (int i = 0; i < m_values.size(); ++i) {
            const qreal x = plot.left() + (i * plot.width() / 60.0);
            points.append(QPointF(x, yOf(m_values.at(i))));
        }
        painter.drawPolyline(points);
        painter.restore();
    }
}

void PingChart::mouseDoubleClickEvent(QMouseEvent* event)
{
    if (event->button() == Qt::LeftButton)
        emit doubleClicked();
    QWidget::mouseDoubleClickEvent(event);
}
