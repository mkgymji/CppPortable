#include <iostream>
#include <string>

#include "mymath.h"
#include "io.h"

int main(int argc, char** argv)
{
    std::string path = (argc >= 2) ? argv[1] : "data/sample.txt";

    const int a = 6;
    const int b = 7;

    std::cout << "add_int(" << a << "," << b << ") = " << add_int(a, b) << "\n";
    std::cout << "mul_int(" << a << "," << b << ") = " << mul_int(a, b) << "\n";

    std::cout << "Reading file: " << path << "\n";
    std::cout << "------------------------------\n";
    std::cout << read_all_text(path) << "\n";
    std::cout << "------------------------------\n";
    return 0;
}
