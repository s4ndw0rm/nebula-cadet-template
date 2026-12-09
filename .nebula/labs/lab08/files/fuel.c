/* fuel.c - average fuel per crate
 *
 * The cargo bay loaded 4735 liters of fuel into 100 crates.
 * The program says the average is 47 liters... but 4735 / 100 is 47.35!
 *
 * In C, int / int gives an int: the decimals are thrown away.
 * Fix the program so it prints the average with 2 decimals.
 *
 * Compile and run:   gcc fuel.c -o fuel   then   ./fuel
 */
#include <stdio.h>

int main(void) {
    int total_liters = 4735;
    int crates = 100;

    /* TODO 1: average must be a double, and the division must not be an int division.
     *         (hint: double average = (double) total_liters / crates;) */
    int average = total_liters / crates;

    /* TODO 2: %d prints an int. A double with 2 decimals is printed with %.2f */
    printf("Average per crate: %d liters\n", average);
    return 0;
}
