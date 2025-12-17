cmake_minimum_required(VERSION 3.16)

project(projekt07_greet LANGUAGES CXX)

add_subdirectory(lib/greet)

add_executable(app
    src/main.cpp
)

target_link_libraries(app PRIVATE greet)
