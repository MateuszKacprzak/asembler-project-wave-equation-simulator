.686
.model flat
public _wave_calculate_next_step

.data

.code
_wave_calculate_next_step PROC
	;prolog podprogramu
	push ebp
	mov ebp, esp
	push ebx

	finit

	mov eax, [ebp+8] ;wsk na y_prev	czyli Ym[n - 1]
	mov ebx, [ebp+12] ;wsk na y_curr czyli Ym[n]
	mov ecx, [ebp+16] ;N
	mov edx, ecx ;kopia N
	; [ebp+20] = r


	;[eax] = Ym[n-1]
	;[ebx-4] = Ym-1[n]
	;[ebx] = Ym[n]
	;[ebx+4] = Ym+1[n]
	;wynik dzialania = Ym[n+1]

	;zakladam ze na pozycji -1 i N+1 znajduja sie 0 czyli dla przypadku Ym[pierwszy z listy] Ym-1[n] = 0 
	;oraz dla Ym[ostatni z listy] Ym+1[n] = 0.

	ptl:

		 cmp ecx, 1 ;sprawdzamy czy prawy skrajny
		 je ostatni
		 fld dword ptr [ebx+4] ;Ym+1[n]
		 jmp dalejOstatni
		 ostatni:
		 fldz ;dodajemy Ym+1[n] = 0
		 dalejOstatni:
		 
		 fld dword ptr [ebx] ;Ym[n]
		 fadd st(0), st(0) ;st0 = 2Ym[n]
		 fsubp ;st0 = Ym+1[n] - 2Ym[n]


		 cmp ecx, edx ;sprawdzamy czy lewy skrajny
		 je pierwszy
		 fld dword ptr [ebx-4] ;Ym-1[n]
		 jmp dalejPierwszy
		 pierwszy:
		 fldz ;dodajemy Ym-1[n] = 0
		 dalejPierwszy:

		 faddp ;st0 = Ym+1[n] - 2Ym[n] + Ym-1[n]
		 fld dword ptr [ebp+20] ;r
		 fmulp ;st0 =r(Ym+1[n] - 2Ym[n] + Ym-1[n])
		 fld dword ptr [ebx] ;Ym[n]
		 fadd st(0), st(0) ;st0 = 2Ym[n], st1 = r(Ym+1[n] - 2Ym[n] + Ym-1[n])
		 fld dword ptr [eax] ;Ym[n-1]
		 fsubp ;st0 = 2Ym[n] - Ym[n-1], st1 = r(Ym+1[n] - 2Ym[n] + Ym-1[n])
		 faddp ;st0 = 2Ym[n] - Ym[n-1] + r(Ym+1[n] - 2Ym[n] + Ym-1[n])
		 fstp dword ptr [eax] ;zapisujemy wynik do y_prev i czyscimy koprocesor
		 add eax, 4 ;zwiekszamy o rozmiar float przesuwajac na kolejna wartosc
		 add ebx, 4
		 loop ptl

	pop ebx
	pop ebp
	ret
_wave_calculate_next_step ENDP
END

;Author: Mateusz Kacprzak
;Project: Wave Equation Simulator
;All rights reserved.