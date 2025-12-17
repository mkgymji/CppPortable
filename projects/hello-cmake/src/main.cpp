#include <iostream>
#include <string>

int main() {
    std::cout << "Ahoj ze CMake C++ projektu!" << std::endl;

    std::string name;
    std::cout << "Zadej sve jmeno: ";
    std::getline(std::cin, name);

    std::cout << "Rad te poznavam, " << name << "!" << std::endl;
    std::cout << "Stiskni Enter pro ukonceni...";
    std::cin.get();

    return 0;
}
