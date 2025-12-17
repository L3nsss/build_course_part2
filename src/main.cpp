#include <iostream>
#include "calc.h"

int main() {
    std::cout << "add(2.2, 3.3) = " << calc::add(2.2, 3.3) << "\n";
    std::cout << "sub(10.0, 4.6) = " << calc::sub(10.0, 4.6) << "\n";
    std::cout << "mul(-2.0, 3.0) = " << calc::mul(-2.0, 3.0) << "\n";
    return 0;
}
