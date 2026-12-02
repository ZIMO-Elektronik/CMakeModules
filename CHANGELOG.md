# Changelog

## 0.14.0
- Add `x86_64-w64-mingw32-gcc-xpack` toolchain file

## 0.13.0
- Add `Findappimagetool` file
- Update to CPM 0.43.2

## 0.12.4
- Update to CPM 0.42.3

## 0.12.3
- Bugfix compiler-specific flags for `target_common_errors`

## 0.12.2
- Update to CPM 0.42.1
- Bugfix `include_what_you_must` paths in windows ([#27](https://github.com/ZIMO-Elektronik/CMakeModules/issues/27))

## 0.12.1
- Bugfix `include_what_you_must` produces `-Wnewline-eof` warnings

## 0.12.0
- Rename `include_what_you_must` to `add_include_what_you_must_target`

## 0.11.0
- Add `include_what_you_must`
- Implicitly include [CMakePrintHelpers](https://cmake.org/cmake/help/latest/module/CMakePrintHelpers.html)

## 0.10.0
- Update to CPM 0.42.0
- Remove errors from `target_common_warnings` and introduces `target_common_errors` instead

## 0.9.5
- Update to CPM 0.41.0

## 0.9.4
- Update to CPM 0.40.8 ([#23](https://github.com/ZIMO-Elektronik/CMakeModules/issues/23))

## 0.9.3
- Update to CPM 0.40.2
- Bugfix `add_clang_format_target` doesn't fail without `clang-format`

## 0.9.2
- Update to CPM 0.40.1

## 0.9.1
- Bugfix don't build tests if [`CMAKE_CURRENT_SOURCE_DIR`](https://cmake.org/cmake/help/latest/variable/CMAKE_CURRENT_SOURCE_DIR.html) != [`CMAKE_SOURCE_DIR`](https://cmake.org/cmake/help/latest/variable/CMAKE_SOURCE_DIR.html)

## 0.9.0
- Update to CPM 0.39.0
- arm-clang and arm-none-eabi-gcc toolchain files set [`CMAKE_SYSTEM_NAME`](https://cmake.org/cmake/help/latest/variable/CMAKE_SYSTEM_NAME.html) to `Generic`

## 0.8.0
- Add `build_qt`
- Add `FindCQtDeployer` file

## 0.7.0
- Add `add_compile_link_options`
- CPM gets added implicitly
- Change `sanitize` to macro

## 0.6.1
- Default `BUILD_TESTING=OFF`

## 0.6.0
- Add `get_cqtdeployer`

## 0.5.0
- Add `find_qt`

## 0.4.1
- `version_from_git` defaults to 0.0.0 if `git describe --tags` errors 

## 0.4.0
- Add `x86_64-w64-mingw32-gcc` toolchain file

## 0.3.0
- Add `add_clang_format_target`

## 0.2.2
- Update to CPM 0.38.6

## 0.2.1
- Fix `target_compile_link_options`

## 0.2.0
- Fix spelling of `sanitize`

## 0.1.2
- `-Werror=` argument `-Werror=implicit-function-declaration` is not valid for C++

## 0.1.1
- Add `-Werror-implicit-function-declaration` to target_common_warnings

## 0.1.0
- Add a whole bunch of `-Werror` flags to target_common_warnings
- Remove target_suppress_warnings (superseded by [FetchContent_Declare](https://cmake.org/cmake/help/latest/module/FetchContent.html) SYSTEM option)

## 0.0.7
- Add METADATA to `version_from_git`

## 0.0.6
- Add `version_from_git`

## 0.0.5
- Remove `fetchcontent_declare_unique`

## 0.0.4
- Add `gcc-12` toolchain file

## 0.0.3
- Add CPM
- Add `minify_html`

## 0.0.2
- Add `target_unity_build`

## 0.0.1
- Initial release