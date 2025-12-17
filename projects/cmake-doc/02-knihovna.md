# Krok 2 – Vlastní knihovna (add_library)

## Cíl kroku

V tomto kroku:
- oddělíme část programu do vlastní knihovny
- pochopíme rozdíl mezi programem a knihovnou
- naučíme se používat příkaz add_library
- propojíme knihovnu s programem

Navazujeme na Krok 1.

---

## Proč knihovna?

Jak projekt roste:
- část kódu se začíná opakovat
- některé části dávají smysl používat na více místech
- jeden velký program se hůře udržuje

Didaktická věta:
Knihovna je kód, který sám neběží, ale někdo jiný ho používá.

---

## Výchozí stav projektu

Projekt z Kroku 1:

```
hello-cmake  
├── CMakeLists.txt  
├── main.cpp  
├── greet.cpp  
└── greet.h  
```

---

## Nová struktura projektu

Funkci greet přesuneme do knihovny:

```
hello-cmake  
├── CMakeLists.txt  
├── main.cpp  
└── greet/  
    ├── greet.cpp  
    └── greet.h  
```

Didaktická věta:
Adresářová struktura projektu vyjadřuje jeho logiku.

---

## Knihovní kód

### Soubor `greet/greet.h`

```cpp
#pragma once

void greet();

---

### Soubor `greet/greet.cpp`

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
#include "greet/greet.h"

int main()
{
    greet();
    return 0;
}
```

---

## Úprava CMakeLists.txt – první krok

Nejprve definujeme knihovnu:

```cmake
add_library(greet
    greet/greet.cpp
)
```

Didaktická věta:
add_library vytváří nový cíl – stejně jako add_executable.

---

## Propojení knihovny s programem

Program musí knihovnu použít:

```cmake
add_executable(hello main.cpp)

target_link_libraries(hello PRIVATE greet)
```

Didaktická věta:
Program knihovnu linkuje, knihovna program nezná.

---

## Kompletní CMakeLists.txt

```cmake
cmake_minimum_required(VERSION 3.16)

project(hello_cmake LANGUAGES CXX)

add_library(greet
    greet/greet.cpp
)

add_executable(hello main.cpp)

target_link_libraries(hello PRIVATE greet)
```

---

## Konfigurace a build

Po změně CMakeLists.txt znovu spusť:

```bash
cmake -S . -B build -G Ninja
```

Poté přelož:
```bash
cmake --build build
```

---

## Důležité poznámky

- knihovna nemá funkci main
- knihovna sama o sobě neběží
- knihovna je vždy použitá nějakým cílem

Didaktická věta:
V CMake všechno existuje proto, aby to někdo linkoval.

---

## Nejčastější chyby v tomto kroku

- snaha spustit knihovnu
- zapomenutí přilinkovat knihovnu k programu
- snaha dát main do knihovny

Didaktické pravidlo:
Knihovna = funkce a třídy, ne program.

---

## Shrnutí kroku

- umíš vytvořit vlastní knihovnu
- chápeš rozdíl mezi knihovnou a programem
- víš, jak knihovnu připojit k executable

Další krok:
naučíme se správně pracovat s include adresáři.
