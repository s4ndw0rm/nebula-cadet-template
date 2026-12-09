/* sensors.c - which hour of the day does gw-03 send the most data?
 *
 * readings[0] is the traffic at 00:00, readings[1] at 01:00, ... readings[23] at 23:00.
 * Complete the loop so it finds the hour with the biggest reading.
 *
 * Compile and run:   gcc sensors.c -o sensors   then   ./sensors
 */
#include <stdio.h>

int main(void) {
    int readings[24] = {  912,  887, 17524,  879,  901,  874,  930,  951,
                          968,  944,  973,  990, 1002,  985,  977,  969,
                          958,  949,  940,  933,  921,  915,  908,  903 };
    int max_hour = 0;                    /* the best hour found so far */

    for (int hour = 1; hour < 24; hour++) {
        /* TODO 1: if readings[hour] is bigger than readings[max_hour],
         *         remember this hour:  max_hour = hour;               */
    }

    printf("Peak hour: %d (%d units)\n", max_hour, readings[max_hour]);
    return 0;
}
