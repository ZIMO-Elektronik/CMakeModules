#[[
MIT License

Copyright (c) 2026 ZIMO Elektronik

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
]]

set(CMAKE_SYSTEM_NAME Windows)
set(CMAKE_SYSTEM_PROCESSOR x86_64)

file(GLOB XPACK_MINGW_ROOT
     $ENV{HOME}/.local/xPacks/@xpack-dev-tools/mingw-w64-gcc/*/.content)
list(GET XPACK_MINGW_ROOT 0 XPACK_MINGW_ROOT)
if(NOT EXISTS ${XPACK_MINGW_ROOT})
  message(FATAL_ERROR "mingw-w64-gcc-xpack not found")
endif()

# Find binaries
find_program(CMAKE_ASM_COMPILER x86_64-w64-mingw32-gcc
             PATHS ${XPACK_MINGW_ROOT}/bin REQUIRED)
find_program(CMAKE_C_COMPILER x86_64-w64-mingw32-gcc
             PATHS ${XPACK_MINGW_ROOT}/bin REQUIRED)
find_program(CMAKE_CXX_COMPILER x86_64-w64-mingw32-g++
             PATHS ${XPACK_MINGW_ROOT}/bin REQUIRED)
find_program(CMAKE_AR x86_64-w64-mingw32-gcc-ar PATHS ${XPACK_MINGW_ROOT}/bin
                                                      REQUIRED)
find_program(CMAKE_RC_COMPILER x86_64-w64-mingw32-windres
             PATHS ${XPACK_MINGW_ROOT}/bin REQUIRED)
find_program(CMAKE_MC_COMPILER x86_64-w64-mingw32-windmc
             PATHS ${XPACK_MINGW_ROOT}/bin REQUIRED)
find_program(CMAKE_Fortran_COMPILER x86_64-w64-mingw32-gfortran
             PATHS ${XPACK_MINGW_ROOT}/bin REQUIRED)
find_program(CMAKE_RANLIB x86_64-w64-mingw32-gcc-ranlib
             PATHS ${XPACK_MINGW_ROOT}/bin REQUIRED)

set(CMAKE_SYSROOT ${XPACK_MINGW_ROOT}/x86_64-w64-mingw32)
set(CMAKE_FIND_ROOT_PATH ${XPACK_MINGW_ROOT}/x86_64-w64-mingw32)

# Search for programs in the build host directories
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
# For libraries and headers in the target directories
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)

# Override boost thread component suffix as mingw-w64-boost is compiled with
# threadapi=win32
set(Boost_THREADAPI win32)
