# Wave Equation Simulator | Hybrid MASM & C Implementation

## O projekcie
Projekt przedstawia wysokowydajną implementację algorytmu numerycznego do obliczania kolejnych kroków czasowych 1D równania falowego. Jest to przykład programowania hybrydowego, łączącego niskopoziomową optymalizację w Asemblerze (MASM) z łatwością zarządzania danymi w języku C.

**Cel projektu:** Symulacja zjawisk fizycznych z maksymalnym wykorzystaniem jednostki zmiennoprzecinkowej procesora (FPU).

---

## Kluczowe cechy
* **Optymalizacja wydajności:** Obliczenia realizowane bezpośrednio na rejestrach koprocesora FPU (ST0-ST7).
* **Integracja systemowa:** Implementacja modułu obliczeniowego jako zewnętrznej biblioteki linkowanej statycznie do aplikacji w języku C.
* **Data Integrity:** Zastosowanie walidacji warunków brzegowych (Dirichlet boundary conditions) bezpośrednio w kodzie niskopoziomowym.
* **Skalowalność:** Architektura przygotowana pod przetwarzanie dużych zbiorów danych (tablice `N` elementów).

---

## Model Matematyczny
Aplikacja rozwiązuje dyskretne równanie falowe metodą różnic skończonych:
$$Y_m[n+1] = 2Y_m[n] - Y_m[n-1] + r (Y_{m+1}[n] - 2Y_m[n] + Y_{m-1}[n])$$

Gdzie:
* `n` - obecna chwila w czasie (czas również dyskretyzujemy więc n+1 będzie kolejną chwilą w czasie a n-1 poprzednią)
* `r ∈ R` - pewna stała
* `Y_m[n]` - wysokość punktu m w aktualnej chwili
* `Y_m[n+1]` - wysokość punktu m w kolejnek chwili
* `Y_m[n-1]` - wysokość punktu m w poprzedniej chwili
* `Y_m-1[n]` - wysokość punktu na lewo od punktu m w aktualnej chwili
* `Y_m+1[n]` - wysokość punktu na prawo od punktu m w aktualnej chwili

---

## Technologie
* **Assembler (MASM x86):** Główny silnik obliczeniowy.
* **C:** Środowisko testowe i interfejs użytkownika.
* **Visual Studio 2022:** Środowisko programistyczne i kompilator.

---

## Instrukcja uruchomienia
1. Otwórz pusty projekt w Visual Studio 2022.
3. Upewnij się, że opcja `BuildDependiences -> BuildCustomizatoin -> masm` jest zaznaczona.
4. Upewnij się, że opcja `Linker -> System -> SubSystem` jest ustawiona na `Console`.
5. Upewnij się, że opcja `Linker -> Debugging -> Generate Debug Info` jest ustawiona na `YES`.
6. Dodaj pliki `main.c` oraz `wave.asm` znajdujące się w folderze `src`.
7. Uruchom program w trybie `x86`.

---

## Przykładowy wynik
Dla impulsu początkowego w punkcie środkowym i `r = 0.5`, system generuje następujący rozkład energii:
`Wejście:`
`y_prev[] = {0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0}`
`y_curr[] = {0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 0.0}`
`Wyjście:`
`y_prev[] = {0.0, 0.0, 0.0, 0.0, 0.5, 1.0, 0.5, 0.0, 0.0, 0.0}`


Author: Mateusz Kacprzak
Project: Wave Equation Simulator
All rights reserved.