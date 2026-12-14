#pragma once

#include <QWidget>

// Draws the SA-MP logo bitmap from the original resources.  Clicking it opens
// the About dialog, like the logo window in the Win32 build.
class LogoWidget : public QWidget
{
    Q_OBJECT

public:
    explicit LogoWidget(QWidget* parent = nullptr);

    QSize sizeHint() const override;

signals:
    void clicked();

protected:
    void paintEvent(QPaintEvent* event) override;
    void mousePressEvent(QMouseEvent* event) override;
    void mouseReleaseEvent(QMouseEvent* event) override;

private:
    bool m_pressed = false;
};
