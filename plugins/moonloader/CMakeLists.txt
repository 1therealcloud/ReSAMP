# moonloader as a plugin: plugins/moonloader.dll2 (.so2) next to the game, all it takes from it is include/resamp_plugin.h
add_subdirectory(libraries)

add_library(moonloader MODULE
	LuaAudio.cpp
	LuaCore.cpp
	LuaDownload.cpp
	LuaGame.cpp
	LuaIni.cpp
	LuaInput.cpp
	LuaJson.cpp
	LuaLibs.cpp
	LuaMemory.cpp
	LuaOpcodes.cpp
	LuaSamp.cpp
	LuaScript.cpp
	LuaSprite.cpp
	MoonLoader.cpp
	libraries/iconv/iconv.cpp
	libraries/mimgui/backend.cpp
	libraries/moonimgui/backend.cpp
	libraries/moonmonet/moonmonet.cpp
	libraries/ssl/https.cpp)

# the game's platform folder only for wintypes.h, windows' names off windows
target_include_directories(moonloader PRIVATE ${CMAKE_SOURCE_DIR}/include ${GTA_SRC_DIR}/platform)
target_compile_definitions(moonloader PRIVATE $<$<CONFIG:Debug>:_DEBUG> $<$<NOT:$<CONFIG:Debug>>:NDEBUG>)
target_link_libraries(moonloader PRIVATE luajit moonloader_libraries CURL::libcurl)

set_target_properties(moonloader PROPERTIES
	CXX_STANDARD 17 CXX_STANDARD_REQUIRED ON CXX_EXTENSIONS OFF
	C_VISIBILITY_PRESET hidden CXX_VISIBILITY_PRESET hidden VISIBILITY_INLINES_HIDDEN ON
	PREFIX ""
	LIBRARY_OUTPUT_DIRECTORY ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/plugins)

if(WIN32)
	set_target_properties(moonloader PROPERTIES SUFFIX .dll2)
	target_compile_definitions(moonloader PRIVATE WIN32 _WINDOWS _WINSOCKAPI_ CURL_STATICLIB _CRT_SECURE_NO_WARNINGS)
	target_link_libraries(moonloader PRIVATE iconv winmm ws2_32 crypt32 secur32 bcrypt iphlpapi imm32 shell32)
	if(MSVC)
		target_compile_options(moonloader PRIVATE /W3)
	endif()
else()
	set_target_properties(moonloader PROPERTIES SUFFIX .so2)
	find_package(Threads REQUIRED)
	target_link_libraries(moonloader PRIVATE Threads::Threads ${CMAKE_DL_LIBS})
endif()
