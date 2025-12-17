cmake_minimum_required(VERSION 3.16)

project(hello LANGUAGES CXX)

add_library(greet
    greet/greet.cpp
)

add_executable(hello main.cpp)

target_link_libraries(hello PRIVATE greet)