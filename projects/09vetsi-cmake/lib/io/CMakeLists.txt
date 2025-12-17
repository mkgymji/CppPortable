add_library(io
    src/io.cpp
)

target_include_directories(io
    PUBLIC
        include
)

target_link_libraries(io
    PRIVATE clib
)
