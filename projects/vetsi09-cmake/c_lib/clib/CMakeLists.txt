add_library(clib
    src/clib.c
)

target_include_directories(clib
    PUBLIC
        include
)
