# the server browser, samp: it starts gta_sa with the server's address
#
# qt is a system dependency (widgets and network), not a vendored one; where it isn't installed the launcher is left
# out of the build and the game alone still builds. tools/exgui/README.md has the packages per distribution.
find_package(QT NAMES Qt6 Qt5 QUIET COMPONENTS Widgets Network)
if(NOT QT_FOUND OR NOT QT_VERSION_MAJOR)
	message(STATUS "samp: Qt not found, the launcher is left out (install qt6-base-dev, or see tools/exgui/README.md)")
	return()
endif()
find_package(Qt${QT_VERSION_MAJOR} QUIET COMPONENTS Widgets Network)
if(NOT Qt${QT_VERSION_MAJOR}_FOUND)
	message(STATUS "samp: Qt ${QT_VERSION_MAJOR} Widgets/Network not found, the launcher is left out")
	return()
endif()
if(Qt${QT_VERSION_MAJOR}_VERSION VERSION_LESS 5.15)
	message(STATUS "samp: Qt ${Qt${QT_VERSION_MAJOR}_VERSION} is older than 5.15, the launcher is left out")
	return()
endif()
message(STATUS "samp: using Qt ${Qt${QT_VERSION_MAJOR}_VERSION}")

if(WIN32)
	enable_language(RC)
endif()

set(SAMP_SOURCES
	source/launcher.h
	source/main.cpp
	source/mainwindow.cpp
	source/mainwindow.h
	source/servermodel.cpp
	source/servermodel.h
	source/query.cpp
	source/query.h
	source/master.cpp
	source/master.h
	source/favorites.cpp
	source/favorites.h
	source/dialogs.cpp
	source/dialogs.h
	source/rcon.cpp
	source/rcon.h
	source/pingchart.cpp
	source/pingchart.h
	source/logowidget.cpp
	source/logowidget.h
	source/util.cpp
	source/util.h
	source/settings.cpp
	source/settings.h
	source/win32style.cpp
	source/win32style.h
	resources.qrc
)

if(QT_VERSION_MAJOR GREATER_EQUAL 6)
	# qt's own entry point: a plain win32 add_executable leaves the linker looking for a WinMain that qt6 doesn't provide
	qt_add_executable(samp ${SAMP_SOURCES})
else()
	add_executable(samp WIN32 ${SAMP_SOURCES})
endif()
set_target_properties(samp PROPERTIES CXX_STANDARD 17 CXX_STANDARD_REQUIRED ON)
set_target_properties(samp PROPERTIES AUTOMOC ON AUTORCC ON)

if(WIN32)
	# windows' icon and version resource; qt 6 sets dpi awareness itself, so the old manifest is gone
	target_sources(samp PRIVATE exgui.rc)
endif()

target_link_libraries(samp PRIVATE
	Qt${QT_VERSION_MAJOR}::Widgets
	Qt${QT_VERSION_MAJOR}::Network
)
