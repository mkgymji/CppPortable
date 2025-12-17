cmake_minimum_required(VERSION 3.16)

project(projekt09_vetsi LANGUAGES C CXX)

add_subdirectory(lib/math)
add_subdirectory(lib/io)
add_subdirectory(c_lib/clib)

add_executable(app
    src/main.cpp
)

target_link_libraries(app
    PRIVATE mymath io clib
)
