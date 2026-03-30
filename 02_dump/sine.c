#include <stdio.h>
#include <math.h>
#include <stdint.h>

#define N 1024
#define PI 3.14159265358979323846

int main() {
    FILE *f = fopen("sine.hex", "w");
    if (!f) {
        printf("Cannot open file!\n");
        return 1;
    }

    for (int i = 0; i < N; i++) {
        double rad = 2.0 * PI * i / N;

        // sine: -1 → +1
        double s = sin(rad);

        // scale to -128 → +127
        int val = (int)round(127.0 * s);

        // clamp (an toàn)
        if (val < -128) val = -128;
        if (val > 127)  val = 127;

        int8_t data = (int8_t)val;

        // in ra dạng HEX 2's complement
        fprintf(f, "%02X\n", (uint8_t)data);
    }

    fclose(f);

    printf("Generated sine_signed.hex with %d signed 8-bit samples.\n", N);
    return 0;
}