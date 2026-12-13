# Copyright 2026 Kai Pastor
# SPDX-License-Identifier: MIT
# This file is part of OpenOrienteering.

if("${SHA512}" STREQUAL "")
    message(FATAL_ERROR "Mandatory input variable SHA512 is not set.")
elseif("${DEST}" STREQUAL "")
    message(FATAL_ERROR "Mandatory input variable DEST is not set.")
endif()

set(ASSET_CACHE_URL "https://github.com/OpenOrienteering/mapper-vcpkg/releases/download" CACHE STRING "Cache base URL")

set(match_found 0)
macro(match_asset key file)
    if(NOT match_found AND "${SHA512}" MATCHES "^${key}")
        set(match_found 1)
        file(DOWNLOAD "${ASSET_CACHE_URL}/${file}" "${DEST}"
            TIMEOUT 30
            STATUS status
        )
        if("${status};" MATCHES "^0;")
            set(status_out "")
        else()
            set(status_out " failed: ${status}")
        endif()
        message(STATUS "match_asset(${key} \"${file}\")${status_out}")
        return()
    endif()
endmacro()

include("${CMAKE_CURRENT_LIST_DIR}/mapper-vcpkg-assets-data.cmake")

if(NOT match_found)
    message(FATAL_ERROR "No asset cache match")
endif()
