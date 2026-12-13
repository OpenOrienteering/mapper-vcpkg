set(VCPKG_TARGET_ARCHITECTURE arm64)
set(VCPKG_CRT_LINKAGE dynamic)
set(VCPKG_LIBRARY_LINKAGE dynamic)
set(VCPKG_CMAKE_SYSTEM_NAME Android)
set(VCPKG_CMAKE_SYSTEM_VERSION 24)
set(VCPKG_MAKE_BUILD_TRIPLET "--host=aarch64-linux-android")
set(VCPKG_CMAKE_CONFIGURE_OPTIONS -DANDROID_ABI=arm64-v8a)

set(VCPKG_BUILD_TYPE release)
set(VCPKG_QT_TARGET_MKSPEC android-clang)

list(APPEND Z_VCPKG_POST_PORTFILE_INCLUDES "${CMAKE_CURRENT_LIST_DIR}/../scripts/strip.cmake")
file(GLOB ndk_paths "/usr/local/lib/android/sdk/ndk/*/toolchains/llvm/prebuilt/*/bin")
find_program(STRIP_COMMAND NAMES llvm-strip PATHS ${ndk_paths})

if(VCPKG_CMAKE_SYSTEM_VERSION VERSION_LESS "28")
    set(X_VCPKG_BUILD_GNU_LIBICONV 1)
endif()
