# Krok 0 – První projekt s CMake

## Cíl kroku

V tomto kroku:
- ověříme, že máme funkční vývojové prostředí
- vytvoříme nejjednodušší možný projekt s CMake
- pochopíme základní workflow práce s CMake v terminálu

V tomto kroku:
- NEřešíme knihovny
- NEřešíme Debug / Release
- NEřešíme VS Code integraci

---

## Co už bys měl mít připravené

- spuštěné vývojové prostředí přes start_dev.bat
- Visual Studio Code
- v terminálu fungují příkazy:

```
g++ --version  
cmake --version  
ninja --version  
```

---

## Základní myšlenka CMake

CMake:
- nepřekládá program
- nevytváří spustitelný soubor přímo

CMake:
- čte soubor CMakeLists.txt
- vygeneruje build systém (např. Ninja)
- ten pak použije kompilátor (g++)

Didaktická věta:
CMake je meta-nástroj: negeneruje program, ale způsob, jak se program přeloží.

---

## Mentální model (zapamatuj si)

`CMakeLists.txt`  
→ cmake (konfigurace)  
→ build systém (Ninja / Make)  
→ kompilátor  

Didaktická věta:
Když nerozumíš tomu, co se děje, vrať se k tomuto schématu.

---

## Poznámka pro ty, kdo znají Makefile

Pokud už máš zkušenost s Makefile, je důležité si hned na začátku ujasnit rozdíl:

Makefile:
- přímo popisuje, jak se program překládá
- binárka obvykle vzniká v kořenovém adresáři projektu
- program se často spouští z téhož adresáře, kde leží vstupní soubory

CMake:
- program nepřekládá přímo
- popisuje projekt nezávisle na nástroji
- binárka typicky vzniká v adresáři build/

Didaktické věty:
- Makefile je recept. CMake je kuchařka, která recept teprve napíše.
- Makefile buildí. CMake nejdřív konfiguruje, až potom se buildí.
- CMake Makefile nenahrazuje – velmi často ho používá.

---


## Struktura projektu
```txt
hello-cmake  
├── CMakeLists.txt  
└── main.cpp  
```

Didaktická věta:
Zdrojový adresář je svatý. CMake do něj nikdy nesmí zapisovat.

---

## Soubor main.cpp

```cpp
#include <iostream>

int main()
{
    std::cout << "Hello CMake!" << std::endl;
    return 0;
}
```

---

## Soubor CMakeLists.txt

```cmake
cmake_minimum_required(VERSION 3.16)

project(hello_cmake LANGUAGES CXX)

add_executable(hello main.cpp)
```

Didaktická věta:
V moderním CMake se všechno vztahuje ke konkrétnímu cíli (target).

---

## Konfigurace projektu (první krok)

```bash
cmake -S . -B build -G Ninja
```

Tento krok:
- čte CMakeLists.txt
- vytváří adresář build
- generuje build systém

Didaktická věta:
Změnil jsem CMakeLists.txt → musím znovu spustit cmake.

---

## Překlad projektu (druhý krok)

```
cmake --build build
```

Didaktická věta:
cmake --build už jen překládá, konfiguraci neřeší.

---

## Spuštění programu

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

- build v kořenovém adresáři projektu  
- zapomenutí znovu spustit cmake po změně konfigurace  
- ruční mazání jednotlivých souborů v build adresáři  

Didaktické pravidlo:
Když si nejsi jistý, smaž celý adresář build a začni znovu.

---

### Důležitý rozdíl: odkud program spouštíš

Častý scénář s Makefile:

```
projekt/  
├── bludiste.exe  
├── mapa1.txt  
└── mapa2.txt  
```

Spuštění:

```
bludiste.exe mapa1.txt
```

Program najde soubor, protože:
- aktuální adresář = kořen projektu
- relativní cesty se vztahují k tomuto adresáři

Typický scénář s CMake:

```
projekt/  
├── mapa1.txt  
├── mapa2.txt  
└── build/  
    └── bludiste.exe  
```

Pokud spustíš:

```
build/bludiste.exe mapa1.txt
```

program soubor nenajde, protože:
- relativní cesta se vyhodnocuje vůči aktuálnímu adresáři

Didaktická věta:
Program nehledá soubory tam, kde leží binárka, ale tam, odkud byl spuštěn.

### Doporučený postup (pro začátek)

Spouštěj program z kořene projektu:
```
build\bludiste.exe mapa1.txt
```

Didaktická věta:
CMake nezměnil práci se soubory – změnil jen místo, kde leží spustitelný program.

---

## Shrnutí kroku

- víš, k čemu CMake slouží
- rozumíš rozdílu mezi konfigurací a buildem
- chápeš rozdíl mezi Makefile a CMake
- víš, odkud program hledá vstupní soubory
- znáš základní workflow práce s CMake

Další krok:
rozdělíme program do více zdrojových souborů.
