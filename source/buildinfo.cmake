# the build's commit, branch and day for the console's start, run on each build. the header is written only when
# they change, its one includer is built again then
# in: GIT_EXECUTABLE, SOURCE_DIR, OUTPUT

set(commit "unknown")
set(branch "unknown")
if(GIT_EXECUTABLE)
	# wsl builds a checkout owned by windows' user
	execute_process(COMMAND "${GIT_EXECUTABLE}" -c safe.directory=* rev-parse HEAD
		WORKING_DIRECTORY "${SOURCE_DIR}" OUTPUT_VARIABLE out RESULT_VARIABLE res
		OUTPUT_STRIP_TRAILING_WHITESPACE ERROR_QUIET)
	if(res EQUAL 0)
		set(commit "${out}")
	endif()
	execute_process(COMMAND "${GIT_EXECUTABLE}" -c safe.directory=* rev-parse --abbrev-ref HEAD
		WORKING_DIRECTORY "${SOURCE_DIR}" OUTPUT_VARIABLE out RESULT_VARIABLE res
		OUTPUT_STRIP_TRAILING_WHITESPACE ERROR_QUIET)
	if(res EQUAL 0)
		set(branch "${out}")
	endif()
endif()

string(TIMESTAMP year "%Y")
string(TIMESTAMP month "%m")
string(TIMESTAMP day "%d")
# no leading zero, c would read it as octal
math(EXPR month "${month}")
math(EXPR day "${day}")

set(content "#pragma once\n\n#define BUILD_COMMIT \"${commit}\"\n#define BUILD_BRANCH \"${branch}\"\n#define BUILD_YEAR ${year}\n#define BUILD_MONTH ${month}\n#define BUILD_DAY ${day}\n")
set(old "")
if(EXISTS "${OUTPUT}")
	file(READ "${OUTPUT}" old)
endif()
if(NOT old STREQUAL content)
	file(WRITE "${OUTPUT}" "${content}")
endif()
