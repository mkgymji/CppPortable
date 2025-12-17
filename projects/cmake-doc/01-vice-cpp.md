# Krok 1 – Projekt s více zdrojovými soubory

## Cíl kroku

V tomto kroku:
- rozdělíme program do více zdrojových souborů
- pochopíme, že CMake nové soubory nehledá automaticky
- upevníme si práci s konfigurací projektu

Navazujeme přímo na Krok 0.

---

## Výchozí stav projektu

Projekt z předchozího kroku vypadal takto:

```txt
hello-cmake  
├── CMakeLists.txt  
└── main.cpp  
```

Program byl malý a celý v jednom souboru.

Didaktická věta:
Jakmile projekt roste, jeden soubor přestává stačit.

---

## Nová struktura projektu

Program rozdělíme do více souborů:

```
hello-cmake  
├── CMakeLists.txt  
├── main.cpp  
├── greet.cpp  
└── greet.h  
```

---

## Hlavičkový soubor

### Soubor `greet.h`

```cpp
#pragma once

void greet();
```

Didaktická věta:
Hlavičkový soubor říká *co existuje*, ne *jak to funguje*.

---

## Implementační soubor

### Soubor `greet.cpp`

```cpp
#include <iostream>
#include "greet.h"

void greet()
{
    std::cout << "Hello from another source file!" << std::endl;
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

## První pokus o překlad (a problém)

Pokud teď pouze spustíš:

```bash
cmake --build build
```

pravděpodobně:
- překlad selže
- nebo se změna vůbec neprojeví

Důvod:
CMake **neví**, že existuje nový soubor `greet.cpp`.

Didaktická věta:
CMake nic nehádá. Všechno mu musíš říct.

---

## Úprava CMakeLists.txt

### Původní verze

```cmake
add_executable(hello main.cpp)
```

### Nová verze

```cmake
add_executable(hello
    main.cpp
    greet.cpp
)
```

Tím CMake výslovně říkáme, které soubory patří do cíle `hello`.

Didaktická věta:
V moderním CMake se zdrojové soubory vážou ke konkrétnímu cíli.

---

## Znovu konfigurace projektu

Po změně CMakeLists.txt je nutné znovu spustit:

```bash
cmake -S . -B build -G Ninja
```

Didaktická věta:
Změnil jsem CMakeLists.txt → znovu spustím cmake.

---

## Překlad a spuštění

```bash
cmake --build build
```

Spuštění programu:

Windows:
```
build\hello.exe
```

Linux / macOS:
```
./build/hello
```

---

## Nejčastější chyby v tomto kroku

- zapomenutí přidat nový `.cpp` soubor do CMakeLists.txt  
- spuštění pouze `cmake --build` bez nové konfigurace  
- snaha, aby CMake soubory „našel sám“  

Didaktické pravidlo:
Explicitní seznam souborů je méně pohodlný, ale spolehlivý.

---

## Shrnutí kroku

- program může být rozdělen do více zdrojových souborů
- všechny `.cpp` soubory musí být uvedeny v CMakeLists.txt
- změna struktury projektu znamená novou konfiguraci

Další krok:
vytvoříme vlastní knihovnu pomocí `add_library`.
