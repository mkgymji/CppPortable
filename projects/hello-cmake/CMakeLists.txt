
## 3️⃣ Ukázkový projekt `hello-cmake`

# nejprve vytvoř build adresář  cmake -S . -B build -G "MinGW Makefiles"

### a) Soubor `projects/hello-cmake/CMakeLists.txt`

cmake_minimum_required(VERSION 3.20)

# Název projektu
project(HelloCMake LANGUAGES CXX)

# C++ standard
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Výstupní spustitelný soubor
add_executable(hello_cmake
    src/main.cpp
)
