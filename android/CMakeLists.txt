# the apk, without gradle: cmake --build <folder> --target apk
# the sdk is ANDROID_SDK's (a cache variable) or ANDROID_HOME's, java is the system's

if(NOT ANDROID_SDK)
	file(TO_CMAKE_PATH "$ENV{ANDROID_HOME}" sdk)
	set(ANDROID_SDK "${sdk}" CACHE PATH "the android sdk" FORCE)
endif()
file(GLOB platforms "${ANDROID_SDK}/platforms/*/android.jar")
file(GLOB build_tools LIST_DIRECTORIES true "${ANDROID_SDK}/build-tools/*")
# only some of the jdk's tools may be in the path (oracle's installer), java itself knows where the rest are
find_program(JAVA java HINTS "$ENV{JAVA_HOME}/bin")
if(JAVA)
	execute_process(COMMAND "${JAVA}" -XshowSettings:properties -version ERROR_VARIABLE java_settings OUTPUT_QUIET)
	if(java_settings MATCHES "java\\.home = ([^\r\n]+)")
		file(TO_CMAKE_PATH "${CMAKE_MATCH_1}" java_home)
	endif()
endif()
foreach(tool javac jar keytool)
	string(TOUPPER ${tool} var)
	find_program(${var} ${tool} HINTS "${java_home}/bin")
endforeach()
if(NOT platforms OR NOT build_tools OR NOT JAVAC OR NOT JAR OR NOT KEYTOOL)
	message(STATUS "no android sdk or java, the apk isn't built")
	return()
endif()
list(SORT platforms COMPARE NATURAL)
list(SORT build_tools COMPARE NATURAL)
list(GET platforms -1 android_jar)
list(GET build_tools -1 build_tools)
if(CMAKE_HOST_WIN32)
	set(exe .exe)
	set(bat .bat)
endif()

set(sdl_java "${THIRDPARTY_DIR}/SDL/android-project/app/src/main/java")
file(GLOB_RECURSE java_sources CONFIGURE_DEPENDS "${sdl_java}/*.java" "${CMAKE_CURRENT_SOURCE_DIR}/java/*.java")
file(GLOB_RECURSE resources CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/res/*")
string(REPLACE "android-" "" min_sdk "${ANDROID_PLATFORM}")

# android updates an app only by the same key. the releases' is outside the repository: its file is in ANDROID_KEYSTORE_FILE,
# its password in ANDROID_KEYSTORE_PASSWORD, both environment variables. without them, and for the debuggable builds, it's
# one of this build folder's own
if(CMAKE_BUILD_TYPE STREQUAL "Release" AND DEFINED ENV{ANDROID_KEYSTORE_FILE})
	file(TO_CMAKE_PATH "$ENV{ANDROID_KEYSTORE_FILE}" keystore)
	if(NOT EXISTS "${keystore}")
		message(FATAL_ERROR "no keystore ${keystore}")
	endif()
	set(keystore_pass env:ANDROID_KEYSTORE_PASSWORD)
	message(STATUS "the apk is signed by ${keystore}")
else()
	set(keystore "${CMAKE_BINARY_DIR}/debug.keystore")
	set(keystore_pass pass:android)
	add_custom_command(OUTPUT "${keystore}"
		COMMAND "${KEYTOOL}" -genkeypair -keystore "${keystore}" -storepass android -keypass android -alias debug
			-keyalg RSA -keysize 2048 -validity 10000 -dname CN=Debug
		VERBATIM)
endif()

# the commits' number, a newer build has to have a greater one. a shallow clone counts only what it has
set(version_code 1)
find_package(Git QUIET)
if(GIT_FOUND)
	execute_process(COMMAND "${GIT_EXECUTABLE}" rev-list --count HEAD WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
		OUTPUT_VARIABLE commits OUTPUT_STRIP_TRAILING_WHITESPACE ERROR_QUIET)
	if(commits)
		set(version_code ${commits})
	endif()
endif()

# sa-mp's files come in a 7z
set(7zip "${THIRDPARTY_DIR}/7zip/C")
add_library(unpack SHARED unpack.c "${7zip}/7zAlloc.c" "${7zip}/7zArcIn.c" "${7zip}/7zBuf.c" "${7zip}/7zCrc.c" "${7zip}/7zCrcOpt.c"
	"${7zip}/7zDec.c" "${7zip}/7zFile.c" "${7zip}/7zStream.c" "${7zip}/Bcj2.c" "${7zip}/CpuArch.c" "${7zip}/Lzma2Dec.c" "${7zip}/LzmaDec.c")
target_include_directories(unpack PRIVATE "${7zip}")
# arm64's branch filters and the like aren't in the archive
target_compile_definitions(unpack PRIVATE Z7_NO_METHODS_FILTERS)
set_target_properties(unpack PROPERTIES C_VISIBILITY_PRESET hidden)

set(work "${CMAKE_CURRENT_BINARY_DIR}")
# the resources and R.java of their numbers
add_custom_command(OUTPUT "${work}/res.apk" "${work}/gen/com/resamp/game/R.java"
	COMMAND "${build_tools}/aapt2${exe}" compile --dir "${CMAKE_CURRENT_SOURCE_DIR}/res" -o "${work}/res.zip"
	COMMAND "${build_tools}/aapt2${exe}" link "$<$<NOT:$<CONFIG:Release>>:--debug-mode>" -I "${android_jar}"
		--manifest "${CMAKE_CURRENT_SOURCE_DIR}/AndroidManifest.xml" --min-sdk-version ${min_sdk} --target-sdk-version 34
		--version-code ${version_code} --version-name 1.0 --java "${work}/gen" -o "${work}/res.apk" "${work}/res.zip"
	DEPENDS AndroidManifest.xml ${resources}
	# without it release's no flag is an empty argument
	COMMAND_EXPAND_LISTS VERBATIM)

set(classes "${work}/classes.jar")
list(APPEND java_sources "${work}/gen/com/resamp/game/R.java")
string(REPLACE ";" "\n" java_list "${java_sources}")
file(CONFIGURE OUTPUT "${work}/sources.txt" CONTENT "${java_list}\n" @ONLY)
add_custom_command(OUTPUT "${work}/classes.dex"
	COMMAND "${CMAKE_COMMAND}" -E rm -rf "${work}/classes"
	COMMAND "${JAVAC}" -nowarn -Xlint:none --release 11 -encoding UTF-8 -classpath "${android_jar}"
		-d "${work}/classes" "@${work}/sources.txt"
	COMMAND "${JAR}" cf "${classes}" -C "${work}/classes" .
	COMMAND "${build_tools}/d8${bat}" --min-api ${min_sdk} --lib "${android_jar}" --output "${work}" "${classes}"
	DEPENDS ${java_sources} "${work}/sources.txt"
	VERBATIM)

set(out "${CMAKE_SOURCE_DIR}/build/binaries/${GTA_OUT_DIR}/${CMAKE_BUILD_TYPE}")
set(apk "${out}/ReSAMP.apk")
set(libs "${work}/apk/lib/${ANDROID_ABI}")
add_custom_command(OUTPUT "${apk}"
	COMMAND "${CMAKE_COMMAND}" -E copy "${work}/res.apk" "${work}/game.apk"
	COMMAND "${CMAKE_COMMAND}" -E make_directory "${libs}" "${out}"
	# the symbols stay in the build folder for ndk-stack
	COMMAND "${CMAKE_STRIP}" -o "${libs}/libmain.so" "$<TARGET_FILE:gta_sa>"
	COMMAND "${CMAKE_STRIP}" -o "${libs}/libSDL3.so" "$<TARGET_FILE:SDL3::SDL3>"
	COMMAND "${CMAKE_STRIP}" -o "${libs}/libunpack.so" "$<TARGET_FILE:unpack>"
	COMMAND "${CMAKE_COMMAND}" -E copy "${work}/classes.dex" "${work}/apk/classes.dex"
	COMMAND "${CMAKE_COMMAND}" -E chdir "${work}/apk" "${JAR}" uf "${work}/game.apk" classes.dex lib
	COMMAND "${build_tools}/zipalign${exe}" -f 4 "${work}/game.apk" "${apk}"
	COMMAND "${build_tools}/apksigner${bat}" sign --ks "${keystore}" --ks-pass ${keystore_pass} "${apk}"
	DEPENDS gta_sa SDL3::SDL3 unpack "${work}/classes.dex" "${keystore}" "${work}/res.apk"
	VERBATIM)
add_custom_target(apk DEPENDS "${apk}")
