#include "calc.h"

namespace calc {

// Округлення до найближчого int (працює і для від’ємних)
static int round_to_int(double x) {
    return (x >= 0.0) ? static_cast<int>(x + 0.5) : static_cast<int>(x - 0.5);
}

int add(double a, double b) { return round_to_int(a + b); }
int sub(double a, double b) { return round_to_int(a - b); }
int mul(double a, double b) { return round_to_int(a * b); }

} // namespace calc
