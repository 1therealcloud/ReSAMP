// imgui 1.72 and cimgui's c api over it, the functions mimgui's ffi calls are the exe's exports
#include "mimgui.h"

namespace mimgui
{
#include "cimgui/imgui/imgui.cpp"
#include "cimgui/imgui/imgui_draw.cpp"
#include "cimgui/imgui/imgui_widgets.cpp"
#include "cimgui/imgui/imgui_demo.cpp"
#include "cimgui/cimgui.cpp"
}
