;******************** (C) COPYRIGHT HAW-Hamburg ********************************
;* File Name          : main.s
;* Author             : Moritz Grube
;* Version            : V1.0
;* Date               : 06.12.2026
;* Description        : A simple implementation of the sieve of Eratosthenes to calculate prime numbers.
;*******************************************************************************
    EXTERN initITSboard
;    EXTERN lcdPrintS            ;Display ausgabe
;    EXTERN GUI_init
;	EXTERN TP_Init

LIMIT equ 1000
PRIME_LEN equ 400

;********************************************
; Data section, aligned on 4-byte boundery
;********************************************

	AREA MyData, DATA, align = 2

sieb   FILL  LIMIT, 0xFF00, 2 ; Skip div by 2. 4,[3],(2),[1] 8,[7],6,[5] 12,[11],10,[(9)] 16,[(15)],14,[13] 20,[19],18,[17]
primes SPACE PRIME_LEN        ; Reserve space for primes

;********************************************
; Code section, aligned on 8-byte boundery
;********************************************

	AREA mycode, CODE, READONLY, ALIGN = 3

;--------------------------------------------
; main subroutine
;--------------------------------------------
	EXPORT main [CODE]
	EXPORT sieb
main	PROC
    BL initITSboard
; Sieb
	LDR R0,=sieb
	MOV R1, #0x00		; store false.
	STRB R1,[R0,#1] 	; set index 1 to false.
	MOV R2, #0xFF		; store true.
	STRB R2,[R0,#2] 	; set index 2 to true.
	MOV R3,#3 			; p = 3.
outer_start
	MUL R4,R3,R3		; v = 9.
	CMP R4, #LIMIT
	BGT outer_end 	; exit when done.
	LDRB R5, [R0, R3]	; Check if value is a prime number.
	CMP R2, R5 			; Check if sive at index p is a prime. (if (sieb[p] == 1) { ... }).
	BNE end_if_00	; skip if it is a prime.
inner_start					; Inner loop label.
	CMP R4, #LIMIT		; Check if we need to exit.
	BGT end_if_00	; skip if we need to exit.
	STRB R1,[R0,R4] 	; Tag multiple of p (sieb[vielfaches] = 0;).
	ADD R4,R4,R3   		; Add multiples of p (vielfaches += p;).
	B inner_start	; start to loop inner.
end_if_00					; skip label.
	ADD R3,#1			; Increment (p++;).
	B outer_start	; start to loop outer.
outer_end					; exit label

; Abspeichern.
	LDR R3, =primes
	MOV R4, #0
save_primes
	CMP R4, #LIMIT		; Check if we are finished.
	BGT end_save_primes	; Exit once we are done.
	LDRB R5, [R0, R4]	; Load true of false value.
	CMP R2, R5			; Check if it is a prime.
	STREQ R4, [R3,#4]! 	; Store prime from index and move to next value in primes.
	ADD R4, R4, #1		; Increment.
	B save_primes		; Loop.
end_save_primes
	TST R0, #1 			; Keep for skipping to last debug point.

forever	b	forever		; nowhere to retun if main ends
	ENDP
	ALIGN
	END
