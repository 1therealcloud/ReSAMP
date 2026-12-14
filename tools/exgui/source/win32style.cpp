#include "win32style.h"

#include <QAbstractItemView>
#include <QAbstractScrollArea>
#include <QApplication>
#include <QCheckBox>
#include <QFontMetrics>
#include <QHeaderView>
#include <QLineEdit>
#include <QMenu>
#include <QMenuBar>
#include <QPainter>
#include <QPalette>
#include <QProxyStyle>
#include <QRadioButton>
#include <QScrollBar>
#include <QStyleFactory>
#include <QStyleOptionButton>
#include <QStyleOptionComplex>
#include <QStyleOptionFrame>
#include <QStyleOptionGroupBox>
#include <QStyleOptionHeader>
#include <QStyleOptionMenuItem>
#include <QStyleOptionProgressBar>
#include <QStyleOptionSlider>
#include <QStyleOptionTab>
#include <QStyleOptionToolButton>
#include <QStyleOptionViewItem>
#include <QTabBar>
#include <QToolBar>
#include <QToolButton>

namespace {

// palette taken from the original launcher screenshot: white content, a very
// light grey chrome, medium grey hairlines and the aero blue selection
const QColor kWhite(0xff, 0xff, 0xff);
const QColor kFace(0xf6, 0xf6, 0xf6);
const QColor kAltRow(0xf0, 0xf0, 0xf0);
const QColor kBorder(0xa7, 0xa6, 0xa7);
const QColor kBorderLight(0xd9, 0xd9, 0xd9);
const QColor kEditTopLeft(0x7f, 0x7f, 0x7f);
const QColor kButtonShadow(0x80, 0x80, 0x80);
const QColor kTabBorder(0x7f, 0x7f, 0x7f);
const QColor kTabStripLine(0xa0, 0xa0, 0xa0);
const QColor kSelection(0x2f, 0x96, 0xf7);
const QColor kHover(0xe5, 0xf3, 0xfc);
const QColor kPressed(0xcc, 0xe4, 0xf7);
const QColor kBlack(0x00, 0x00, 0x00);
const QColor kDisabled(0xa0, 0xa0, 0xa0);

void drawBorder(QPainter* painter, const QRect& rect, const QColor& color)
{
    if (rect.width() < 1 || rect.height() < 1)
        return;
    painter->save();
    painter->setPen(color);
    painter->setBrush(Qt::NoBrush);
    painter->drawRect(rect.adjusted(0, 0, -1, -1));
    painter->restore();
}

void drawEditFrame(QPainter* painter, const QRect& rect)
{
    if (rect.width() < 3 || rect.height() < 3)
        return;
    painter->save();
    painter->setPen(kEditTopLeft);
    painter->setBrush(Qt::NoBrush);
    painter->drawRect(rect.adjusted(0, 0, -1, -1));
    painter->restore();
}

void drawFocusRect(QPainter* painter, const QRect& rect)
{
    if (rect.width() < 2 || rect.height() < 2)
        return;
    QPen pen(kBlack);
    pen.setStyle(Qt::DotLine);
    pen.setWidth(1);
    painter->save();
    painter->setPen(pen);
    painter->setBrush(Qt::NoBrush);
    painter->drawRect(rect.adjusted(0, 0, -1, -1));
    painter->restore();
}

void drawCheckMark(QPainter* painter, const QRect& rect, const QColor& color)
{
    QPen pen(color);
    pen.setWidth(2);
    pen.setCapStyle(Qt::FlatCap);
    pen.setJoinStyle(Qt::MiterJoin);
    painter->save();
    painter->setRenderHint(QPainter::Antialiasing, false);
    painter->setPen(pen);
    // the indicator is 13x13: keep the tick two pixels away from its edges
    painter->drawLine(QPoint(rect.left() + 3, rect.top() + 6),
                      QPoint(rect.left() + 6, rect.top() + 9));
    painter->drawLine(QPoint(rect.left() + 6, rect.top() + 9),
                      QPoint(rect.left() + 10, rect.top() + 3));
    painter->restore();
}

void drawArrow(QPainter* painter, const QRect& rect, Qt::ArrowType type, const QColor& color, int size = 4)
{
    QPolygon points;
    const int cx = rect.center().x();
    const int cy = rect.center().y();
    switch (type) {
    case Qt::UpArrow:
        points << QPoint(cx - size, cy + size / 2) << QPoint(cx + size, cy + size / 2)
               << QPoint(cx, cy - size);
        break;
    case Qt::DownArrow:
        points << QPoint(cx - size, cy - size / 2) << QPoint(cx + size, cy - size / 2)
               << QPoint(cx, cy + size);
        break;
    case Qt::LeftArrow:
        points << QPoint(cx + size / 2, cy - size) << QPoint(cx + size / 2, cy + size)
               << QPoint(cx - size, cy);
        break;
    default:
        points << QPoint(cx - size / 2, cy - size) << QPoint(cx - size / 2, cy + size)
               << QPoint(cx + size, cy);
        break;
    }
    painter->save();
    painter->setPen(Qt::NoPen);
    painter->setBrush(color);
    painter->drawPolygon(points);
    painter->restore();
}

QFont tabFont(const QFont& font)
{
    QFont bold = font;
    bold.setBold(true);
    return bold;
}

class Win32Style : public QProxyStyle
{
public:
    Win32Style()
        : QProxyStyle(QStyleFactory::create(QStringLiteral("Fusion")))
    {
    }

    void drawPrimitive(PrimitiveElement element, const QStyleOption* option, QPainter* painter,
                       const QWidget* widget) const override
    {
        switch (element) {
        case PE_PanelMenuBar:
            painter->fillRect(option->rect, kWhite);
            painter->setPen(kButtonShadow);
            painter->drawLine(option->rect.left(), option->rect.bottom(),
                              option->rect.right(), option->rect.bottom());
            return;
        case PE_PanelToolBar:
            painter->fillRect(option->rect, kFace);
            painter->setPen(kWhite);
            painter->drawLine(option->rect.left(), option->rect.top(),
                              option->rect.right(), option->rect.top());
            return;
        case PE_PanelStatusBar:
            painter->fillRect(option->rect, kFace);
            painter->setPen(kTabStripLine);
            painter->drawLine(option->rect.left(), option->rect.top(),
                              option->rect.right(), option->rect.top());
            return;
        case PE_PanelMenu:
            painter->fillRect(option->rect, kWhite);
            drawBorder(painter, option->rect, kBorder);
            return;
        case PE_FrameMenu:
            return;
        case PE_Frame:
            if (qobject_cast<const QAbstractScrollArea*>(widget)) {
                painter->fillRect(option->rect, kFace);
                drawBorder(painter, option->rect, kBorder);
                return;
            }
            break;
        case PE_FrameLineEdit:
            drawEditFrame(painter, option->rect);
            return;
        case PE_PanelLineEdit:
            // qlineedit paints the panel primitive but not always the frame, so
            // the field border is drawn here as well
            painter->fillRect(option->rect, (option->state & State_Enabled) ? kWhite : kFace);
            drawEditFrame(painter, option->rect);
            return;
        case PE_IndicatorCheckBox: {
            const QRect box = option->rect;
            painter->fillRect(box, kWhite);
            // draw all four hairlines on the very edge so the indicator really
            // measures 13x13, as the win32 control does
            painter->setPen(kBorder);
            painter->drawLine(box.topLeft(), box.topRight());
            painter->drawLine(box.topLeft(), box.bottomLeft());
            painter->drawLine(box.bottomLeft(), box.bottomRight());
            painter->drawLine(box.topRight(), box.bottomRight());
            if (option->state & State_On)
                drawCheckMark(painter, box, kBlack);
            else if (option->state & State_NoChange)
                painter->fillRect(box.adjusted(3, 3, -3, -3), kBorder);
            return;
        }
        case PE_IndicatorRadioButton: {
            const QRectF circle = QRectF(option->rect).adjusted(0.5, 0.5, -0.5, -0.5);
            painter->save();
            painter->setRenderHint(QPainter::Antialiasing, true);
            painter->setPen(kBorder);
            painter->setBrush(kWhite);
            painter->drawEllipse(circle);
            if (option->state & State_On) {
                painter->setPen(Qt::NoPen);
                painter->setBrush(kBlack);
                painter->drawEllipse(circle.adjusted(4, 4, -4, -4));
            }
            painter->restore();
            return;
        }
        case PE_IndicatorHeaderArrow: {
            const auto* header = qstyleoption_cast<const QStyleOptionHeader*>(option);
            if (!header)
                break;
            Qt::ArrowType type = Qt::NoArrow;
            if (header->sortIndicator == QStyleOptionHeader::SortUp)
                type = Qt::UpArrow;
            else if (header->sortIndicator == QStyleOptionHeader::SortDown)
                type = Qt::DownArrow;
            if (type != Qt::NoArrow)
                drawArrow(painter, option->rect, type, kBlack, 3);
            return;
        }
        case PE_IndicatorToolBarSeparator:
            painter->fillRect(option->rect, kFace);
            painter->setPen(kBorder);
            painter->drawLine(option->rect.center().x(), option->rect.top() + 4,
                              option->rect.center().x(), option->rect.bottom() - 4);
            return;
        case PE_PanelItemViewItem: {
            const auto* item = qstyleoption_cast<const QStyleOptionViewItem*>(option);
            if (!item)
                break;
            const bool selected = item->state & State_Selected;
            const bool alternate = item->features & QStyleOptionViewItem::Alternate;
            painter->fillRect(item->rect, selected ? kSelection : (alternate ? kAltRow : kWhite));
            if (!selected) {
                // a single flat hairline between columns; the selected row
                // stays one solid blue block
                painter->setPen(QColor(0xe0, 0xe0, 0xe0));
                painter->drawLine(item->rect.right(), item->rect.top(),
                                  item->rect.right(), item->rect.bottom() - 1);
            }
            return;
        }
        case PE_IndicatorItemViewItemCheck:
            painter->fillRect(option->rect, kWhite);
            drawBorder(painter, option->rect, kBorder);
            if (option->state & State_On)
                drawCheckMark(painter, option->rect, kBlack);
            return;
        case PE_PanelTipLabel:
            painter->fillRect(option->rect, kWhite);
            drawBorder(painter, option->rect, kBorder);
            return;
        case PE_FrameFocusRect:
            // a selected list row is one solid blue block; the dotted cell
            // focus rectangle would cut it into pieces
            if (qobject_cast<const QAbstractItemView*>(widget))
                return;
            drawFocusRect(painter, option->rect);
            return;
        default:
            break;
        }
        QProxyStyle::drawPrimitive(element, option, painter, widget);
    }

    void drawControl(ControlElement element, const QStyleOption* option, QPainter* painter,
                     const QWidget* widget) const override
    {
        switch (element) {
        case CE_MenuBarEmptyArea:
            painter->fillRect(option->rect, kWhite);
            painter->setPen(kButtonShadow);
            painter->drawLine(option->rect.left(),
                              (widget ? widget->height() : option->rect.bottom()) - 1,
                              option->rect.right(),
                              (widget ? widget->height() : option->rect.bottom()) - 1);
            return;
        case CE_MenuBarItem: {
            const auto* item = qstyleoption_cast<const QStyleOptionMenuItem*>(option);
            if (!item)
                break;
            const bool active = option->state & (State_Selected | State_Sunken | State_MouseOver);
            painter->fillRect(option->rect, active ? kSelection : kWhite);
            painter->setPen(active ? kWhite : kBlack);
            painter->setFont(item->font);
            QString shown = item->text;
            if (!shown.contains(QLatin1Char('&')))
                shown.prepend(QLatin1Char('&'));
            painter->drawText(option->rect, Qt::AlignCenter | Qt::TextShowMnemonic, shown);
            painter->setPen(kButtonShadow);
            const int bottom = (widget ? widget->height() : option->rect.bottom()) - 1;
            painter->drawLine(option->rect.left(), bottom, option->rect.right(), bottom);
            return;
        }
        case CE_MenuItem: {
            const auto* item = qstyleoption_cast<const QStyleOptionMenuItem*>(option);
            if (!item)
                break;
            drawMenuItem(painter, item);
            return;
        }
        case CE_HeaderSection: {
            const auto* header = qstyleoption_cast<const QStyleOptionHeader*>(option);
            if (!header)
                break;
            const bool pressed = header->state & (State_Sunken | State_On);
            const bool hover = header->state & State_MouseOver;
            painter->fillRect(header->rect, pressed ? kBorderLight : (hover ? kHover : kFace));
            painter->setPen(kBorder);
            painter->drawLine(header->rect.bottomLeft(), header->rect.bottomRight());
            painter->drawLine(header->rect.topRight(), header->rect.bottomRight());
            return;
        }
        case CE_HeaderLabel: {
            const auto* header = qstyleoption_cast<const QStyleOptionHeader*>(option);
            if (!header)
                break;
            QRect textRect = header->rect.adjusted(6, 0, -6, 0);
            if (header->sortIndicator != QStyleOptionHeader::None)
                textRect.adjust(0, 0, -8, 0);
            Qt::Alignment alignment = header->textAlignment;
            if ((alignment & Qt::AlignHorizontal_Mask) == 0)
                alignment |= Qt::AlignLeft;
            alignment |= Qt::AlignVCenter;
            painter->setPen((header->state & State_Enabled) ? kBlack : kDisabled);
            painter->setFont(QApplication::font());
            painter->drawText(textRect, alignment | Qt::TextShowMnemonic, header->text);
            return;
        }
        case CE_HeaderEmptyArea:
            painter->fillRect(option->rect, kFace);
            painter->setPen(kBorder);
            painter->drawLine(option->rect.bottomLeft(), option->rect.bottomRight());
            return;
        case CE_TabBarTabShape: {
            const auto* tab = qstyleoption_cast<const QStyleOptionTab*>(option);
            if (!tab)
                break;
            drawTab(painter, *tab);
            return;
        }
        case CE_TabBarTabLabel: {
            const auto* tab = qstyleoption_cast<const QStyleOptionTab*>(option);
            if (!tab)
                break;
            painter->setPen((tab->state & State_Enabled) ? kBlack : kDisabled);
            painter->setFont(tabFont(QApplication::font()));
            painter->drawText(tab->rect, Qt::AlignCenter | Qt::TextShowMnemonic, tab->text);
            if (tab->state & State_HasFocus) {
                QRect focus = tab->rect.adjusted(4, 3, -4, -3);
                drawFocusRect(painter, focus);
            }
            return;
        }
        case CE_CheckBox:
        case CE_RadioButton: {
            const auto* button = qstyleoption_cast<const QStyleOptionButton*>(option);
            if (!button)
                break;
            const bool radio = element == CE_RadioButton;
            const SubElement indicatorElement = radio ? SE_RadioButtonIndicator : SE_CheckBoxIndicator;
            const SubElement contentsElement = radio ? SE_RadioButtonContents : SE_CheckBoxContents;
            const QRect indicator = subElementRect(indicatorElement, button, widget);
            const QRect contents = subElementRect(contentsElement, button, widget);
            QStyleOptionButton indicatorOption = *button;
            indicatorOption.rect = indicator;
            drawPrimitive(radio ? PE_IndicatorRadioButton : PE_IndicatorCheckBox, &indicatorOption,
                          painter, widget);
            painter->setPen((button->state & State_Enabled) ? kBlack : kDisabled);
            painter->setFont(QApplication::font());
            painter->drawText(contents, Qt::AlignLeft | Qt::AlignVCenter | Qt::TextShowMnemonic,
                              button->text);
            if (button->state & State_HasFocus) {
                const QFontMetrics metrics(QApplication::font());
                const int textWidth = qMin(contents.width(),
                                           metrics.horizontalAdvance(button->text));
                QRect focus(contents.left(), contents.center().y() - metrics.height() / 2,
                            textWidth, metrics.height());
                focus = focus.adjusted(-1, -1, 1, 1);
                if (widget)
                    focus = focus.intersected(widget->rect());
                drawFocusRect(painter, focus);
            }
            return;
        }
        case CE_PushButtonBevel:
            drawPushButtonBevel(painter, option);
            return;
        case CE_PushButtonLabel:
            drawPushButtonLabel(painter, option);
            return;
        case CE_PushButton:
            drawPushButtonBevel(painter, option);
            drawPushButtonLabel(painter, option);
            return;
        case CE_ProgressBar:
            drawProgressBar(painter, option);
            return;
        case CE_ProgressBarLabel: {
            const auto* bar = qstyleoption_cast<const QStyleOptionProgressBar*>(option);
            if (!bar)
                break;
            painter->setPen(kBlack);
            painter->setFont(QApplication::font());
            painter->drawText(bar->rect, Qt::AlignCenter, bar->text);
            return;
        }
        case CE_ToolButtonLabel: {
            const auto* button = qstyleoption_cast<const QStyleOptionToolButton*>(option);
            if (!button)
                break;
            drawToolButtonContents(painter, *button);
            return;
        }
        case CE_ToolBar:
            painter->fillRect(option->rect, kFace);
            return;
        case CE_Splitter: {
            painter->fillRect(option->rect, kFace);
            const int x = option->rect.center().x();
            painter->setPen(kBorder);
            painter->drawLine(x, option->rect.top() + 2, x, option->rect.bottom() - 2);
            return;
        }
        case CE_SizeGrip: {
            painter->fillRect(option->rect, kFace);
            const int right = option->rect.right();
            const int bottom = option->rect.bottom();
            for (int i = 0; i < 3; ++i) {
                const int offset = i * 4;
                painter->setPen(kBorder);
                painter->drawLine(right - offset - 1, bottom - 1, right - 1, bottom - offset - 1);
            }
            return;
        }
        default:
            break;
        }
        QProxyStyle::drawControl(element, option, painter, widget);
    }

    void drawComplexControl(ComplexControl control, const QStyleOptionComplex* option,
                            QPainter* painter, const QWidget* widget) const override
    {
        switch (control) {
        case CC_ToolButton:
            drawToolButton(painter, option);
            return;
        case CC_ScrollBar:
            drawScrollBar(painter, option, widget);
            return;
        case CC_GroupBox:
            drawGroupBox(painter, option);
            return;
        default:
            break;
        }
        QProxyStyle::drawComplexControl(control, option, painter, widget);
    }

    QRect subElementRect(SubElement element, const QStyleOption* option,
                         const QWidget* widget = nullptr) const override
    {
        QRect rect = QProxyStyle::subElementRect(element, option, widget);
        if (element == SE_ItemViewItemText) {
            // the original list keeps a little more air between the cell edge
            // and the text than fusion does
            rect.adjust(4, 0, 0, 0);
        } else if (element == SE_LineEditContents) {
            // qlineedit already keeps a small inner margin; this adds the
            // required two pixels vertically and a little air on the right
            rect.adjust(0, 2, -2, -2);
        }
        return rect;
    }

    int pixelMetric(PixelMetric metric, const QStyleOption* option = nullptr,
                    const QWidget* widget = nullptr) const override
    {
        switch (metric) {
        case PM_DefaultFrameWidth:
            return 1;
        case PM_ButtonMargin:
            return 4;
        case PM_ButtonDefaultIndicator:
            return 1;
        case PM_MenuBarHMargin:
        case PM_MenuBarVMargin:
            return 2;
        case PM_MenuBarPanelWidth:
            return 0;
        case PM_MenuBarItemSpacing:
            return 0;
        case PM_MenuPanelWidth:
            return 1;
        case PM_MenuHMargin:
        case PM_MenuVMargin:
            return 2;
        case PM_MenuDesktopFrameWidth:
            return 1;
        case PM_MenuButtonIndicator:
            return 12;
        case PM_IndicatorWidth:
        case PM_IndicatorHeight:
        case PM_ExclusiveIndicatorWidth:
        case PM_ExclusiveIndicatorHeight:
            return 13;
        case PM_CheckBoxLabelSpacing:
        case PM_RadioButtonLabelSpacing:
            return 5;
        case PM_ScrollBarExtent:
            return 16;
        case PM_ScrollBarSliderMin:
            return 16;
        case PM_HeaderMargin:
            return 2;
        case PM_HeaderGripMargin:
            return 4;
        case PM_HeaderMarkSize:
            return 8;
        case PM_ToolBarIconSize:
            return 16;
        case PM_ToolBarItemSpacing:
            return 0;
        case PM_ToolBarItemMargin:
            return 2;
        case PM_ToolBarSeparatorExtent:
            return 5;
        case PM_ToolBarFrameWidth:
            return 0;
        case PM_ToolBarHandleExtent:
            return 8;
        case PM_ToolBarExtensionExtent:
            return 12;
        case PM_TabBarTabOverlap:
            return 1;
        case PM_TabBarTabHSpace:
            return 30;
        case PM_TabBarTabVSpace:
            return 6;
        case PM_TabBarBaseHeight:
            return 2;
        case PM_TabBarBaseOverlap:
            return 1;
        case PM_TabBarScrollButtonWidth:
            return 16;
        case PM_SizeGripSize:
            return 14;
        case PM_SpinBoxFrameWidth:
            return 1;
        case PM_ComboBoxFrameWidth:
            return 1;
        case PM_ProgressBarChunkWidth:
            return 9;
        case PM_FocusFrameHMargin:
            return 4;
        case PM_FocusFrameVMargin:
            return 2;
        default:
            break;
        }
        return QProxyStyle::pixelMetric(metric, option, widget);
    }

    QSize sizeFromContents(ContentsType type, const QStyleOption* option, const QSize& size,
                           const QWidget* widget = nullptr) const override
    {
        switch (type) {
        case CT_MenuBarItem: {
            const auto* item = qstyleoption_cast<const QStyleOptionMenuItem*>(option);
            const int width = item ? QFontMetrics(item->font).horizontalAdvance(item->text) + 16
                                   : size.width() + 16;
            return QSize(width, 16);
        }
        case CT_MenuBar:
            return QSize(size.width(), 20);
        case CT_MenuItem: {
            const auto* item = qstyleoption_cast<const QStyleOptionMenuItem*>(option);
            if (!item)
                break;
            if (item->menuItemType == QStyleOptionMenuItem::Separator)
                return QSize(size.width(), 7);
            const int height = qMax(20, QFontMetrics(QApplication::font()).height() + 7);
            const int gutter = qMax(16, item->maxIconWidth) + 14;
            return QSize(size.width() + gutter, height);
        }
        case CT_TabBarTab:
            return QSize(qMax(76, size.width() + 8), 20);
        case CT_HeaderSection:
            return QSize(size.width(), 18);
        case CT_LineEdit:
            return QSize(size.width(), qMax(21, size.height()));
        case CT_PushButton: {
            const auto* button = qstyleoption_cast<const QStyleOptionButton*>(option);
            const QString text = button ? button->text : QString();
            const int width = QFontMetrics(QApplication::font()).horizontalAdvance(text) + 24;
            return QSize(qMax(75, width), 23);
        }
        case CT_ToolButton:
            return QSize(22, 22);
        default:
            break;
        }
        return QProxyStyle::sizeFromContents(type, option, size, widget);
    }

    int styleHint(StyleHint hint, const QStyleOption* option = nullptr,
                  const QWidget* widget = nullptr, QStyleHintReturn* returnData = nullptr) const override
    {
        switch (hint) {
        case SH_UnderlineShortcut:
            return 1;
        case SH_MenuBar_AltKeyNavigation:
            return 1;
        case SH_Menu_Scrollable:
            return 0;
        case SH_ToolButtonStyle:
            return Qt::ToolButtonIconOnly;
        case SH_ScrollBar_Transient:
            return 0;
        case SH_ComboBox_Popup:
            return 0;
        default:
            break;
        }
        return QProxyStyle::styleHint(hint, option, widget, returnData);
    }

    QPalette standardPalette() const override
    {
        QPalette palette(kFace);
        palette.setColor(QPalette::Window, kFace);
        palette.setColor(QPalette::WindowText, kBlack);
        palette.setColor(QPalette::Base, kWhite);
        palette.setColor(QPalette::AlternateBase, kAltRow);
        palette.setColor(QPalette::ToolTipBase, kWhite);
        palette.setColor(QPalette::ToolTipText, kBlack);
        palette.setColor(QPalette::Text, kBlack);
        palette.setColor(QPalette::Button, kFace);
        palette.setColor(QPalette::ButtonText, kBlack);
        palette.setColor(QPalette::BrightText, kWhite);
        palette.setColor(QPalette::Light, kWhite);
        palette.setColor(QPalette::Midlight, QColor(0xf0, 0xf0, 0xf0));
        palette.setColor(QPalette::Mid, kBorderLight);
        palette.setColor(QPalette::Dark, kBorder);
        palette.setColor(QPalette::Shadow, kBorder);
        palette.setColor(QPalette::Highlight, kSelection);
        palette.setColor(QPalette::HighlightedText, kWhite);
        palette.setColor(QPalette::Link, QColor(0x00, 0x66, 0xcc));
        palette.setColor(QPalette::LinkVisited, QColor(0x80, 0x00, 0x80));
        palette.setColor(QPalette::PlaceholderText, kDisabled);
        palette.setColor(QPalette::Disabled, QPalette::WindowText, kDisabled);
        palette.setColor(QPalette::Disabled, QPalette::Text, kDisabled);
        palette.setColor(QPalette::Disabled, QPalette::ButtonText, kDisabled);
        palette.setColor(QPalette::Disabled, QPalette::HighlightedText, kWhite);
        return palette;
    }

private:
    void drawMenuItem(QPainter* painter, const QStyleOptionMenuItem* item) const
    {
        if (item->menuItemType == QStyleOptionMenuItem::Separator) {
            const int y = item->rect.center().y();
            painter->setPen(kBorderLight);
            painter->drawLine(item->rect.left() + 2, y, item->rect.right() - 2, y);
            return;
        }

        const bool enabled = item->state & State_Enabled;
        const bool active = enabled && (item->state & (State_Selected | State_Sunken));
        painter->fillRect(item->rect, active ? kSelection : kWhite);
        const QColor textColor = active ? kWhite : (enabled ? kBlack : kDisabled);

        const int iconWidth = qMax(16, item->maxIconWidth);
        const int textLeft = item->rect.left() + iconWidth + 4;
        QRect iconRect(item->rect.left() + 3, item->rect.top(), iconWidth, item->rect.height());
        if (!item->icon.isNull()) {
            const QRect target(iconRect.left() + (iconRect.width() - 16) / 2,
                               iconRect.top() + (iconRect.height() - 16) / 2, 16, 16);
            item->icon.paint(painter, target, Qt::AlignCenter,
                             enabled ? QIcon::Normal : QIcon::Disabled);
        } else if (item->checkType != QStyleOptionMenuItem::NotCheckable && item->checked) {
            QRect checkRect(iconRect.left() + (iconRect.width() - 13) / 2,
                            iconRect.center().y() - 6, 13, 13);
            drawCheckMark(painter, checkRect, active ? kWhite : kBlack);
        }

        QString text = item->text;
        if (!text.contains(QLatin1Char('&')))
            text.prepend(QLatin1Char('&'));
        QString shortcut;
        const int tab = text.indexOf(QLatin1Char('\t'));
        if (tab >= 0) {
            shortcut = text.mid(tab + 1);
            text = text.left(tab);
        }

        int rightReserve = 8;
        if (item->menuItemType == QStyleOptionMenuItem::SubMenu)
            rightReserve += 12;
        if (!shortcut.isEmpty())
            rightReserve += QFontMetrics(item->font).horizontalAdvance(shortcut) + 12;

        QRect textRect(textLeft, item->rect.top(), item->rect.right() - textLeft - rightReserve,
                       item->rect.height());
        if (textRect.width() > 4) {
            painter->setPen(textColor);
            painter->setFont(item->font);
            painter->drawText(textRect, Qt::AlignLeft | Qt::AlignVCenter | Qt::TextShowMnemonic,
                              text);
        }

        if (!shortcut.isEmpty()) {
            const int width = QFontMetrics(item->font).horizontalAdvance(shortcut);
            QRect shortcutRect(item->rect.right() - width - 8, item->rect.top(), width,
                               item->rect.height());
            painter->setPen(textColor);
            painter->drawText(shortcutRect, Qt::AlignRight | Qt::AlignVCenter, shortcut);
        }

        if (item->menuItemType == QStyleOptionMenuItem::SubMenu)
            drawArrow(painter, QRect(item->rect.right() - 14, item->rect.top(), 10,
                                     item->rect.height()),
                      Qt::RightArrow, textColor, 3);
    }

    void drawTab(QPainter* painter, const QStyleOptionTab& tab) const
    {
        const QRect rect = tab.rect;
        const bool selected = tab.state & State_Selected;
        const int slope = qMin(6, qMax(2, rect.width() / 5));

        // trapezoid, wider at the bottom; the top corners are the slanted
        // sides themselves, as in the native tab control
        const QPoint topLeft(rect.left(), rect.top());
        const QPoint topRight(rect.right(), rect.top());
        const QPoint bottomRight(rect.right() - slope, rect.bottom());
        const QPoint bottomLeft(rect.left() + slope, rect.bottom());
        QPolygon shape;
        shape << topLeft << topRight << bottomRight << bottomLeft;

        // start the gradient just under the outline so an unselected tab is
        // already grey in its very first interior row
        QLinearGradient gradient(QPoint(rect.left(), rect.top() + 1),
                                 QPoint(rect.left(), rect.bottom()));
        if (selected) {
            gradient.setColorAt(0.0, QColor(255, 255, 255));
            gradient.setColorAt(1.0, QColor(0xf7, 0xf7, 0xf7));
        } else {
            gradient.setColorAt(0.0, QColor(0xf0, 0xf0, 0xf0));
            gradient.setColorAt(1.0, QColor(0xdc, 0xdc, 0xdc));
        }

        painter->save();
        painter->setRenderHint(QPainter::Antialiasing, false);
        painter->setClipRegion(QRegion(shape));
        painter->fillRect(rect, gradient);
        painter->restore();

        painter->save();
        painter->setRenderHint(QPainter::Antialiasing, false);
        painter->setPen(QPen(kTabBorder, 1));
        painter->drawLine(topRight, bottomRight);
        painter->drawLine(bottomLeft, topLeft);
        if (selected) {
            // the selected tab opens upwards into the page and has its dark
            // edge at the bottom instead
            painter->drawLine(bottomLeft, bottomRight);
        } else {
            painter->drawLine(topLeft, topRight);
        }
        painter->restore();
    }

    void drawPushButtonBevel(QPainter* painter, const QStyleOption* option) const
    {
        const auto* button = qstyleoption_cast<const QStyleOptionButton*>(option);
        if (!button)
            return;
        const bool pressed = button->state & (State_Sunken | State_On);
        const bool hover = button->state & State_MouseOver;
        const bool isDefault = button->features & QStyleOptionButton::DefaultButton;

        painter->fillRect(button->rect, pressed ? kPressed : (hover ? kHover : kFace));
        painter->setPen(isDefault ? kSelection : kBorder);
        painter->drawRect(button->rect.adjusted(0, 0, -1, -1));
    }

    void drawPushButtonLabel(QPainter* painter, const QStyleOption* option) const
    {
        const auto* button = qstyleoption_cast<const QStyleOptionButton*>(option);
        if (!button)
            return;
        const bool enabled = button->state & State_Enabled;
        const bool pressed = button->state & (State_Sunken | State_On);
        QRect textRect = button->rect.adjusted(6, 3, -6, -3);
        if (pressed)
            textRect.translate(1, 1);

        painter->setFont(QApplication::font());
        painter->setPen(enabled ? kBlack : kDisabled);

        const QSize iconSize = button->iconSize.isValid() ? button->iconSize : QSize(16, 16);
        if (!button->icon.isNull()) {
            const QRect iconRect(textRect.left(), textRect.center().y() - iconSize.height() / 2,
                                 iconSize.width(), iconSize.height());
            button->icon.paint(painter, iconRect, Qt::AlignCenter,
                               enabled ? QIcon::Normal : QIcon::Disabled);
            textRect.setLeft(iconRect.right() + 5);
        }
        painter->drawText(textRect, Qt::AlignCenter | Qt::TextShowMnemonic, button->text);

        if (enabled && (button->state & (State_HasFocus | State_Selected))) {
            QRect focus = button->rect.adjusted(4, 4, -5, -5);
            if (pressed)
                focus.translate(1, 1);
            drawFocusRect(painter, focus);
        }
    }

    void drawToolButtonContents(QPainter* painter, const QStyleOptionToolButton& button) const
    {
        const bool enabled = button.state & State_Enabled;
        const QRect rect = button.rect;
        const QSize iconSize = button.iconSize.isValid() ? button.iconSize : QSize(16, 16);
        const bool hasArrow = button.features & QStyleOptionToolButton::MenuButtonPopup;
        const QRect iconRect(rect.left() + (rect.width() - iconSize.width()) / 2,
                             rect.top() + (rect.height() - iconSize.height()) / 2,
                             iconSize.width(), iconSize.height());
        if (!button.icon.isNull()) {
            button.icon.paint(painter, iconRect, Qt::AlignCenter,
                              enabled ? QIcon::Normal : QIcon::Disabled);
        } else if (!button.text.isEmpty()) {
            painter->setPen(enabled ? kBlack : kDisabled);
            painter->setFont(button.font);
            painter->drawText(rect, Qt::AlignCenter | Qt::TextShowMnemonic, button.text);
        }
        if (hasArrow)
            drawArrow(painter, QRect(rect.right() - 9, rect.bottom() - 9, 8, 8), Qt::DownArrow,
                      enabled ? kBlack : kDisabled, 3);
    }

    void drawToolButton(QPainter* painter, const QStyleOptionComplex* option) const
    {
        const auto* button = qstyleoption_cast<const QStyleOptionToolButton*>(option);
        if (!button)
            return;
        const bool pressed = button->state & (State_Sunken | State_On);
        const bool hover = button->state & State_MouseOver;

        // flat toolbar buttons, like the aero toolbars in the original: only a
        // hover/press state gets a border
        painter->fillRect(button->rect, pressed ? kPressed : (hover ? kHover : kFace));
        if (pressed || hover) {
            painter->setPen(kBorder);
            painter->drawRect(button->rect.adjusted(0, 0, -1, -1));
        }

        painter->save();
        painter->setClipRect(button->rect);
        drawToolButtonContents(painter, *button);
        painter->restore();
    }

    void drawGroupBox(QPainter* painter, const QStyleOptionComplex* option) const
    {
        const auto* group = qstyleoption_cast<const QStyleOptionGroupBox*>(option);
        if (!group)
            return;

        const QRect rect = group->rect;
        const QFontMetrics metrics(QApplication::font());
        const int top = rect.top() + metrics.height() / 2;
        const int textWidth = metrics.horizontalAdvance(group->text);
        QRect titleRect(rect.left() + 7, rect.top(), textWidth + 2, metrics.height());

        painter->fillRect(titleRect, kFace);
        painter->setPen(kBorder);
        painter->drawLine(rect.left(), top, titleRect.left() - 3, top);
        painter->drawLine(titleRect.right() + 3, top, rect.right() - 1, top);
        painter->drawLine(rect.left(), top, rect.left(), rect.bottom() - 1);
        painter->drawLine(rect.right() - 1, top, rect.right() - 1, rect.bottom() - 1);
        painter->drawLine(rect.left(), rect.bottom() - 1, rect.right() - 1, rect.bottom() - 1);

        painter->setPen(group->textColor.isValid() ? group->textColor : kBlack);
        painter->setFont(QApplication::font());
        painter->drawText(titleRect, Qt::AlignLeft | Qt::AlignVCenter | Qt::TextShowMnemonic,
                          group->text);
    }

    void drawScrollBar(QPainter* painter, const QStyleOptionComplex* option,
                       const QWidget* widget) const
    {
        const auto* bar = qstyleoption_cast<const QStyleOptionSlider*>(option);
        if (!bar)
            return;

        const bool horizontal = bar->orientation == Qt::Horizontal;
        const bool enabled = bar->state & State_Enabled;
        const QRect rect = bar->rect;

        QRect subLine = subControlRect(CC_ScrollBar, bar, SC_ScrollBarSubLine, widget);
        QRect addLine = subControlRect(CC_ScrollBar, bar, SC_ScrollBarAddLine, widget);
        QRect slider = subControlRect(CC_ScrollBar, bar, SC_ScrollBarSlider, widget);

        painter->fillRect(rect, kFace);

        const auto drawArrowButton = [&](const QRect& button, Qt::ArrowType type) {
            if (!button.isValid())
                return;
            painter->fillRect(button, kFace);
            drawBorder(painter, button, kBorderLight);
            drawArrow(painter, button, type, enabled ? QColor(0x60, 0x60, 0x60) : kDisabled, 3);
        };
        drawArrowButton(subLine, horizontal ? Qt::LeftArrow : Qt::UpArrow);
        drawArrowButton(addLine, horizontal ? Qt::RightArrow : Qt::DownArrow);

        QRect groove = rect;
        if (horizontal) {
            groove.setLeft(subLine.right() + 1);
            groove.setRight(addLine.left() - 1);
        } else {
            groove.setTop(subLine.bottom() + 1);
            groove.setBottom(addLine.top() - 1);
        }
        if (groove.isValid() && groove.width() > 0 && groove.height() > 0) {
            painter->fillRect(groove, kFace);
            painter->setPen(kBorderLight);
            painter->drawLine(groove.topLeft(), groove.topRight());
            painter->drawLine(groove.topLeft(), groove.bottomLeft());
        }

        if (slider.isValid() && slider.width() > 1 && slider.height() > 1) {
            painter->fillRect(slider, enabled ? kBorderLight : kFace);
            drawBorder(painter, slider, kBorder);
            painter->setPen(kBorder);
            if (horizontal) {
                const int x = slider.left() + slider.width() / 2 - 4;
                for (int i = 0; i < 3; ++i)
                    painter->drawLine(x + i * 3, slider.top() + 4, x + i * 3, slider.bottom() - 4);
            } else {
                const int y = slider.top() + slider.height() / 2 - 4;
                for (int i = 0; i < 3; ++i)
                    painter->drawLine(slider.left() + 4, y + i * 3, slider.right() - 4, y + i * 3);
            }
        }
    }

    void drawProgressBar(QPainter* painter, const QStyleOption* option) const
    {
        const auto* bar = qstyleoption_cast<const QStyleOptionProgressBar*>(option);
        if (!bar)
            return;
        painter->fillRect(bar->rect, kWhite);
        drawBorder(painter, bar->rect, kBorder);
        QRect contents = bar->rect.adjusted(2, 2, -2, -2);
        if (bar->maximum <= bar->minimum || bar->progress <= bar->minimum)
            return;
        const int span = bar->maximum - bar->minimum;
        const int width = contents.width() * (bar->progress - bar->minimum) / span;
        QRect chunk(contents.left(), contents.top(), qMax(0, width), contents.height());
        painter->save();
        painter->setClipRect(contents);
        painter->fillRect(chunk, kSelection);
        painter->setPen(kWhite);
        for (int x = contents.left(); x < contents.left() + width; x += 9)
            painter->drawLine(x, contents.top(), x, contents.bottom());
        painter->restore();
    }
};

} // namespace

namespace win32style {

void apply(QApplication& application)
{
    auto* style = new Win32Style;
    application.setStyle(style);
    application.setPalette(style->standardPalette());

    QFont font;
#ifdef Q_OS_WIN
    font.setFamilies({QStringLiteral("Tahoma"), QStringLiteral("MS Sans Serif"),
                      QStringLiteral("Liberation Sans")});
#else
    font.setFamilies({QStringLiteral("Liberation Sans"), QStringLiteral("Tahoma"),
                      QStringLiteral("DejaVu Sans")});
#endif
    font.setPixelSize(11);
    application.setFont(font);

    // QLineEdit derives its own one-line height from the font, which is a few
    // pixels shorter than the edit control in the original
    application.setStyleSheet(QStringLiteral("QLineEdit { min-height: 18px; }"));
}

} // namespace win32style
