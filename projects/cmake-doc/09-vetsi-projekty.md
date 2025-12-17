# Krok 9 – Větší projekty a CMake jako základ

## Cíl kroku

V tomto závěrečném kroku:
- ukážeme si, jak CMake funguje ve větších projektech
- spojíme více knihoven dohromady
- ukážeme mix C a C++ kódu
- uzavřeme mentální model celého kurzu

Navazujeme na Krok 8.

---

## Důležitá myšlenka na úvod

CMake:
- není jen nástroj na školní úlohy
- používá se v reálných projektech
- škáluje od jednoho souboru po miliony řádků kódu

Didaktická věta:
Malý CMake projekt je jen malý výřez velkého.

---

## Typická struktura většího projektu

```
projekt/
├── CMakeLists.txt
├── CMakePresets.json
├── src/
│   └── main.cpp
├── lib/
│   ├── math/
│   │   ├── include/
│   │   └── src/
│   └── io/
│       ├── include/
│       └── src/
├── c_lib/
│   ├── include/
│   └── src/
├── data/
└── build-*/
```

Didaktická věta:
Velký projekt je strom, ne hromada souborů.

---

## Více knihoven

Každá knihovna:
- má vlastní adresář
- má vlastní CMakeLists.txt
- definuje své rozhraní

Příklad:

```cmake
add_library(math
    src/math.cpp
)

target_include_directories(math
    PUBLIC include
)
```

Didaktická věta:
Každá knihovna má svou odpovědnost.

---

## Propojování knihoven

Program knihovny **linkuje**, knihovny se navzájem **neznají**, pokud nemusí.

```cmake
target_link_libraries(app
    PRIVATE math io
)
```

Didaktická věta:
Závislosti mají směr.

---

## Mix C a C++

CMake zvládá více jazyků v jednom projektu.

V horním `CMakeLists.txt`:

```cmake
project(projekt LANGUAGES C CXX)
```

Knihovna v C:

```cmake
add_library(clib
    src/clib.c
)

target_include_directories(clib
    PUBLIC include
)
```

Použití v C++ programu:

```cmake
target_link_libraries(app PRIVATE clib)
```

Didaktická věta:
CMake spojuje jazyky, ne odděluje.

---

## Co CMake řeší za tebe

- správné volání překladače
- správné linkování
- závislosti mezi cíli
- přenositelnost mezi platformami

Didaktická věta:
CMake řeší infrastrukturu, ty řešíš problém.

---

## Co CMake neřeší

- logiku programu
- architekturu algoritmů
- kvalitu kódu

Didaktická věta:
CMake ti nepomůže, když nevíš, co program má dělat.

---

## Typický pracovní postup

1. Upravíš zdrojový kód
2. Spustíš Build (nebo Configure + Build)
3. Spustíš program
4. Když je něco rozbité → Clean / Hard clean

Didaktická věta:
Když víš, co děláš, nástroje tě nezdržují.

---

## Kam dál

Po tomto kurzu:
- rozumíš modernímu CMake
- umíš pracovat multiplatformně
- dokážeš číst cizí CMake projekty
- nejsi závislý na jednom IDE

Didaktická věta:
Nástroje se mění, principy zůstávají.

---

## Závěrečné shrnutí kurzu

- CMake je meta-nástroj
- pracuje s cíli (targets)
- odděluje zdroje, build a data
- škáluje od malých po velké projekty
- dává ti kontrolu nad buildem

Závěrečná věta:
**Když rozumíš CMake, rozumíš tomu, jak se software staví.**
