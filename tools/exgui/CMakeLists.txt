# the server browser, samp.exe: it starts gta_sa.exe with the server's address
add_executable(samp WIN32
	source/controls.cpp
	source/dialogs.cpp
	source/favorites.cpp
	source/forms.cpp
	source/main.cpp
	source/master.cpp
	source/menus.cpp
	source/query.cpp
	source/rcon.cpp
	source/serverlist.cpp
	source/util.cpp
	exgui.rc
)
target_compile_features(samp PRIVATE cxx_std_17)
# the manifest is in the resources
target_link_options(samp PRIVATE /MANIFEST:NO)
