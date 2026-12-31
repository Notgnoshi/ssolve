#include "ssolve/check.h"
#include "ssolve/puzzle.h"

#include <stdlib.h>

int main()
{
    ssolve_puzzle_t puzzle = {0};
    ssolve_puzzle_t color_hints = {0};

    const ssolve_check_result_t result = ssolve_check_puzzle(puzzle, color_hints);
    return result == SSOLVE_CHECK_UNSOLVED ? EXIT_SUCCESS : EXIT_FAILURE;
}
