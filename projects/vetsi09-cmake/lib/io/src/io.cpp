#include "io.h"
#include <fstream>
#include <sstream>

extern "C" {
#include "clib.h"
}

std::string read_all_text(const std::string& path)
{
    std::ifstream f(path);
    std::ostringstream ss;
    ss << f.rdbuf();

    // Use a tiny C helper (just to demonstrate C/C++ boundary)
    clib_touch();

    return ss.str();
}
