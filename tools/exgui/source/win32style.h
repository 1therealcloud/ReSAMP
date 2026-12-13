#pragma once

class QApplication;

// Applies the deterministic windows classic look to the launcher: a custom
// proxy style on top of Fusion, a fixed palette and the bitmap-era font.
namespace win32style {
void apply(QApplication& application);
}
