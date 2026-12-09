/* backwards.c - the access code was stored backwards
 *
 * In C a string is an array of characters that ends with '\0'.
 *   char word[] = "CAT";   ->   'C' 'A' 'T' '\0'
 * strlen(word) gives 3 (it does not count the '\0').
 *
 * Complete the loop so `code` gets the characters of `stored` in reverse order.
 *
 * Compile and run:   gcc backwards.c -o backwards   then   ./backwards
 */
#include <stdio.h>
#include <string.h>

int main(void) {
    char stored[] = "7120-THGIN-ARORUA";
    char code[sizeof(stored)];
    int n = strlen(stored);

    for (int i = 0; i < n; i++) {
        /* TODO 1: the first letter of code is the LAST letter of stored, and so on.
         *         (hint: code[i] = stored[n - 1 - i];)                              */
    }
    code[n] = '\0';                      /* every C string must end with '\0' */

    printf("Access code: %s\n", code);
    return 0;
}
