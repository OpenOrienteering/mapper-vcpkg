# Apply cmake args from environment variable CMAKE_ARGS,
# avoiding quotation quirks and code injections in GHA shell code
separate_arguments(args UNIX_COMMAND "$ENV{CMAKE_ARGS}")
foreach(arg IN LISTS args)
    if(arg MATCHES "^-D([^=: ]+):([A-Z]+)=(.*)")
        set("${CMAKE_MATCH_1}" "${CMAKE_MATCH_3}" CACHE "${CMAKE_MATCH_2}" "via ENV{CMAKE_ARGS}")
    elseif(arg MATCHES "^-D([^=: ]+)=(.*)")
        set("${CMAKE_MATCH_1}" "${CMAKE_MATCH_2}" CACHE STRING "via ENV{CMAKE_ARGS}")
    else()
        message(FATAL_ERROR "Unsupported argument: ${arg}")
    endif()
endforeach()
