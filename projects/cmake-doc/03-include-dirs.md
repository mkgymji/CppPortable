# Krok 3 – target_include_directories

## Cíl kroku

V tomto kroku:
- pochopíme, proč zatím fungovalo `#include "greet/greet.h"`
- naučíme se oddělit *rozhraní knihovny* od její implementace
- použijeme `target_include_directories`
- pochopíme význam slov PRIVATE / PUBLIC / INTERFACE

Navazujeme na Krok 2.

---

## Problém, který zatím ignorujeme

V Kroku 2 jsme psali:

```cpp
#include "greet/greet.h"
```

To funguje, ale:
- hlavní program zná vnitřní strukturu knihovny
- změna adresářů rozbije celý projekt
- knihovna není „čistě použitelná“

Didaktická věta:
Uživatel knihovny nemá vědět, kde leží její zdrojové soubory.

---

## Cíl: čisté rozhraní knihovny

Chceme, aby program psal jen:

```cpp
#include "greet.h"
```

A vůbec neřešil, kde knihovna leží.

---

## Doporučená struktura projektu

```
hello-cmake
├── CMakeLists.txt
├── main.cpp
├── greet
│   ├── include
│   │   └── greet.h
│   └── src
│       └── greet.cpp
└── build
```

Didaktická věta:
Struktura projektu má odpovídat tomu, jak se kód používá.

---

## Úprava knihovny

### Soubor `greet/include/greet.h`

```cpp
#pragma once

void greet();
```

---

### Soubor `greet/src/greet.cpp`

```cpp
#include <iostream>
#include "greet.h"

void greet()
{
    std::cout << "Hello from library!" << std::endl;
}
```

---

## Úprava hlavního programu

### Soubor `main.cpp`

```cpp
#include "greet.h"

int main()
{
    greet();
    return 0;
}
```

---

## Úprava CMakeLists.txt

### Definice knihovny

```cmake
add_library(greet
    greet/src/greet.cpp
)
```

---

### Nastavení include adresářů

```cmake
target_include_directories(greet
    PUBLIC
        greet/include
)
```

Didaktická věta:
Include adresáře patří ke konkrétnímu cíli, ne ke globálnímu projektu.

---

## Význam PUBLIC / PRIVATE / INTERFACE

- PRIVATE  
  používá jen samotná knihovna

- PUBLIC  
  používá knihovna i kdokoli, kdo ji linkuje

- INTERFACE  
  používají pouze uživatelé knihovny

Didaktická věta:
PUBLIC znamená „přenášej dál“.

---

## Kompletní CMakeLists.txt

```cmake
cmake_minimum_required(VERSION 3.16)

project(hello_cmake LANGUAGES CXX)

add_library(greet
    greet/src/greet.cpp
)

target_include_directories(greet
    PUBLIC
        greet/include
)

add_executable(hello main.cpp)

target_link_libraries(hello PRIVATE greet)
```

---

## Konfigurace a build

```bash
cmake -S . -B build -G Ninja
cmake --build build
```

---

## Nejčastější chyby v tomto kroku

- použití `include_directories()` místo `target_include_directories()`
- přidání include cesty globálně
- špatná volba PRIVATE / PUBLIC

Didaktická věta:
Moderní CMake je o cílech, ne o globálních nastaveních.

---

## Shrnutí kroku

- hlavičky tvoří rozhraní knihovny
- `target_include_directories` říká, odkud se hlavičky berou
- PUBLIC / PRIVATE určuje, kdo co vidí

Další krok:
Debug vs Release.
