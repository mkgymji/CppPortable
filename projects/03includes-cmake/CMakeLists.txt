cmake_minimum_required(VERSION 3.16)

project(hello LANGUAGES CXX)

add_library(greet
    greet/src/greet.cpp
)

add_executable(hello main.cpp)

target_include_directories(greet PUBLIC greet/include)
target_link_libraries(hello PRIVATE greet)