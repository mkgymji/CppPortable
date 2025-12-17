add_library(greet
    src/greet.cpp
)

target_include_directories(greet
    PUBLIC
        include
)
