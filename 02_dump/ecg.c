#include <stdio.h>
#include <math.h>
#include <stdint.h>

#define N 1024
#define PI 3.14159265358979323846

int main() {

    FILE *f = fopen("ecg.hex", "w");
    if (!f) {
        printf("Cannot open file!\n");
        return 1;
    }

    for (int i = 0; i < N; i++) {

        double t = (double)i / N;

        // synthetic ECG waveform (centered gần 0)
        double ecg =
              0.1 * sin(2 * PI * t)              // baseline
            + 0.8 * exp(-pow((t-0.25)/0.02,2))   // R peak
            - 0.2 * exp(-pow((t-0.20)/0.03,2))   // Q
            - 0.2 * exp(-pow((t-0.30)/0.03,2));  // S

        // scale về signed -128 → +127
        int val = (int)round(ecg * 127.0);

        // clamp
        if (val < -128) val = -128;
        if (val > 127)  val = 127;

        int8_t sample = (int8_t)val;

        // ghi hex dạng 2’s complement
        fprintf(f, "%02X\n", (uint8_t)sample);
    }

    fclose(f);

    printf("Generated ecg.hex with %d signed 8-bit samples.\n", N);

    return 0;
}