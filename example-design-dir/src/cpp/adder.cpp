#include "Hector.h"
#include <stdint.h>
#include <cmath>
#include <algorithm>

#define N 32

void add(uint64_t x, uint64_t y, uint64_t &sum, uint64_t &cout) {
    sum = (x+y) & ((1ULL << N) - 1ULL);
    cout = (x + y) >> N;
}

int DPV_wrapper () {
    uint64_t x,y,sum,cout;
    Hector::registerInput ("x", x);
    Hector::registerInput ("y", y);
    Hector::registerOutput ("sum", sum);
    Hector::registerOutput ("cout", cout);

    Hector::beginCapture();
    add(x, y, sum, cout);
    Hector::endCapture();
    return 0;
}
