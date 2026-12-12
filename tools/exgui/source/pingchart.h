#pragma once

#include <QVector>
#include <QWidget>

// Small ping history graph, equivalent to the original owner-drawn "ExChart"
// window class.
class PingChart : public QWidget
{
    Q_OBJECT

public:
    explicit PingChart(QWidget* parent = nullptr);

    void addPing(double value);
    void clear();

    QSize sizeHint() const override;
    QSize minimumSizeHint() const override;

signals:
    void doubleClicked();

protected:
    void paintEvent(QPaintEvent* event) override;
    void mouseDoubleClickEvent(QMouseEvent* event) override;

private:
    QVector<double> m_values;
    double m_max = 50.0;
};
