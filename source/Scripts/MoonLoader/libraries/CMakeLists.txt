# moonloader's built-in libraries, upstream's code as it is
add_library(moonloader_libraries STATIC
	luasocket/auxiliar.c
	luasocket/buffer.c
	luasocket/compat.c
	luasocket/except.c
	luasocket/inet.c
	luasocket/io.c
	luasocket/luasocket.c
	luasocket/mime.c
	luasocket/options.c
	luasocket/select.c
	luasocket/tcp.c
	luasocket/timeout.c
	luasocket/udp.c
	cjson/fpconv.c
	cjson/lua_cjson.c
	cjson/strbuf.c
	md5/des56.c
	md5/ldes56.c
	md5/md5.c
	md5/md5lib.c
	base64/lbase64.c
	lfs/lfs.c
	lpeg/lpcap.c
	lpeg/lpcode.c
	lpeg/lpcset.c
	lpeg/lpprint.c
	lpeg/lptree.c
	lpeg/lpvm.c)
target_link_libraries(moonloader_libraries PRIVATE luajit)
target_compile_definitions(moonloader_libraries PRIVATE LUASOCKET_API= LFS_EXPORT=)
if(WIN32)
	target_sources(moonloader_libraries PRIVATE luasocket/wsocket.c)
	target_compile_definitions(moonloader_libraries PRIVATE _WIN32_WINNT=0x0601 _CRT_SECURE_NO_WARNINGS _WINSOCK_DEPRECATED_NO_WARNINGS
		DISABLE_INVALID_NUMBERS)
	target_link_libraries(moonloader_libraries PRIVATE ws2_32)
else()
	target_sources(moonloader_libraries PRIVATE luasocket/usocket.c)
endif()
if(MSVC)
	target_compile_options(moonloader_libraries PRIVATE /w)
	set_source_files_properties(cjson/lua_cjson.c PROPERTIES COMPILE_DEFINITIONS strncasecmp=_strnicmp)
else()
	target_compile_options(moonloader_libraries PRIVATE -w)
endif()
