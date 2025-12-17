add_library(mymath
    src/mymath.cpp
)

target_include_directories(mymath
    PUBLIC
        include
)
