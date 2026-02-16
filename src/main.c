#include <stdio.h>
#include <stdlib.h>

//funkcja wywolujaca podprogram w asemblerze MASM do obliczania wysokosci punktu m w kolejnej chwili. Szczegoly w README.md
void wave_calculate_next_step(float* y_prev, float* y_curr, int N, float r);

void print_wave(float* y, int N) {
    for (int i = 0; i < N; i++) {
        printf("%.2f ", y[i]);
    }
    printf("\n");
}

int main() {
    int N = 10;          
    float r = 0.5f;      
    //wynik zapisuje zastepujac wartosci w tablicy y_prev
    float y_prev[] = { 1.0f, 1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f };

    float y_curr[] = { 2.0f, 1.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, 0.0f, 0.0f, 0.0f };

    printf("Stan aktualny (Yn):\n");
    print_wave(y_curr, N);

    wave_calculate_next_step(y_prev, y_curr, N, r);

    printf("\nStan nastepny (Yn+1) obliczony przez MASM:\n");
    print_wave(y_prev, N);

    return 0;
}

//Author: Mateusz Kacprzak
//Project: Wave Equation Simulator
//All rights reserved.