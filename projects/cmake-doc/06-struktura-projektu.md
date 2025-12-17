# Krok 6 – Doporučená struktura projektu

## Cíl kroku

V tomto kroku:
- sjednotíme strukturu projektu používanou v kurzu
- oddělíme zdrojové kódy, hlavičky, data a build
- ukážeme strukturu, která je čitelná pro studenty i nástroje
- připravíme půdu pro VS Code integraci

Navazujeme na Krok 5.

---

## Proč řešit strukturu projektu

Bez jasné struktury:
- se projekty rychle stanou nepřehledné
- míchají se zdrojové soubory, data a build výstupy
- studenti dělají build „kde se dá“

Didaktická věta:
Struktura projektu je součástí řešení, ne kosmetika.

---

## Základní pravidla

- zdrojové soubory nepatří do build adresáře
- build adresář je spotřební
- data nepatří ke zdrojovým kódům
- knihovny mají jasné rozhraní

Didaktická věta:
Když nevíš, kam soubor patří, struktura je špatně.

---

## Doporučená struktura pro výuku

```
projekt/
├── CMakeLists.txt
├── src/
│   └── main.cpp
├── lib/
│   └── greet/
│       ├── include/
│       │   └── greet.h
│       └── src/
│           └── greet.cpp
├── data/
│   ├── mapa1.txt
│   └── mapa2.txt
└── build/
```

Didaktická věta:
Adresáře vyjadřují roli souborů, ne nástroj.

---

## CMakeLists.txt – horní úroveň

```cmake
cmake_minimum_required(VERSION 3.16)

project(projekt LANGUAGES CXX)

add_subdirectory(lib/greet)

add_executable(app
    src/main.cpp
)

target_link_libraries(app PRIVATE greet)
```

---

## CMakeLists.txt – knihovna greet

Soubor `lib/greet/CMakeLists.txt`:

```cmake
add_library(greet
    src/greet.cpp
)

target_include_directories(greet
    PUBLIC
        include
)
```

Didaktická věta:
Každý adresář, který něco buildí, má vlastní CMakeLists.txt.

---

## Proč používáme add_subdirectory

- rozděluje projekt na logické části
- umožňuje růst projektu
- připravuje cestu pro větší projekty

Didaktická věta:
Velký projekt je jen hodně malých projektů vedle sebe.

---

## Práce s build adresářem

- build adresář:
  - můžeš kdykoli smazat
  - nepatří do Gitu
  - může jich být více (Debug / Release)

Didaktická věta:
Build adresář je výsledek, ne zdroj.

---

## Práce s daty

- data patří do `data/`
- program se spouští z kořene projektu
- relativní cesty se vztahují k pracovnímu adresáři

Didaktická věta:
Data jsou součástí běhu programu, ne překladu.

---

## Nejčastější chyby

- zdrojové soubory v build adresáři
- build v kořeni projektu
- míchání dat a kódu
- jeden CMakeLists.txt pro celý svět

Didaktické pravidlo:
Jedna věc = jeden adresář = jeden CMakeLists.txt.

---

## Shrnutí kroku

- víš, jak má vypadat přehledný CMake projekt
- rozumíš roli jednotlivých adresářů
- projekt je připravený pro další nástroje

Další krok:
VS Code a CMake (tasks.json, spuštění, parametry).
