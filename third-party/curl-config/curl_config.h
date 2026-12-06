/* libcurl's configuration for the msvc builds (third-party/curl.vcxproj), from cmake's curl_config.h for windows with
   schannel. config-win32.h only takes msvc 2010-2013. The tls backend and the protocols are chosen in the project */
#ifndef GTASA_CURL_CONFIG_H
#define GTASA_CURL_CONFIG_H

#define CURL_OS "Windows"

#define USE_WIN32_CRYPTO 1
#define USE_IPV6 1
#define USE_RESOLV_THREADED 1
#define USE_UNIX_SOCKETS 1

#define HAVE_BOOL_T 1
#define HAVE_CLOSESOCKET 1
#define HAVE_FCNTL_H 1
#define HAVE_FREEADDRINFO 1
#define HAVE_GETADDRINFO 1
#define HAVE_GETADDRINFO_THREADSAFE 1
#define HAVE_GETHOSTNAME 1
#define HAVE_GETPEERNAME 1
#define HAVE_GETSOCKNAME 1
#define HAVE_IOCTLSOCKET 1
#define HAVE_IOCTLSOCKET_FIONBIO 1
#define HAVE_IO_H 1
#define HAVE_LOCALE_H 1
#define HAVE_RECV 1
#define HAVE_SEND 1
#define HAVE_SETLOCALE 1
#define HAVE_SIGNAL 1
#define HAVE_SOCKADDR_IN6_SIN6_SCOPE_ID 1
#define HAVE_SOCKET 1
#define HAVE_STDBOOL_H 1
#define HAVE_STRUCT_SOCKADDR_STORAGE 1
#define HAVE_STRUCT_TIMEVAL 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_SYS_UTIME_H 1
#define HAVE_UTIME 1

#define SIZEOF_INT 4
#define SIZEOF_LONG 4
#define SIZEOF_OFF_T 4
#define SIZEOF_CURL_OFF_T 8
#define SIZEOF_TIME_T 8
#ifdef _WIN64
#define SIZEOF_CURL_SOCKET_T 8
#define SIZEOF_SIZE_T 8
#define ssize_t __int64
#else
#define SIZEOF_CURL_SOCKET_T 4
#define SIZEOF_SIZE_T 4
#define ssize_t long
#endif

#endif
