;************************************************
;* Beginn der globalen Daten *
;************************************************
                   AREA MyData, DATA, align = 2
Base
VariableA          DCW 0x1234 ; Define constant (half)word
VariableB          DCW 0x4711

VariableC          DCD  0     ; Define constant doubleword

MeinHalbwortFeld   DCW 0x22 , 0x3e , -52, 78 , 0x27 , 0x45

MeinWortFeld       DCD 0x12345678 , 0x9dca5986
                   DCD -872415232 , 1308622848
                   DCD 0x27000000
                   DCD 0x45000000

MeinTextFeld       DCB "ABab0123",0 ; Define constant byte

                   EXPORT VariableA
                   EXPORT VariableB
                   EXPORT VariableC
                   EXPORT MeinHalbwortFeld
                   EXPORT MeinWortFeld
                   EXPORT MeinTextFeld

;***********************************************
;* Beginn des Programms *
;************************************************
    AREA |.text|, CODE, READONLY, ALIGN = 3
; ----- S t a r t des Hauptprogramms -----
                EXPORT main
                EXTERN initITSboard
main            PROC
                bl    initITSboard                 ; HW Initialisieren

; Laden von Konstanten in Register
                mov   r0,#0x12                      ; Anw-01: Write 18 into register 0.
                mov   r1,#-128                      ; Anw-02: Write -128 into register 1.
                ldr   r2,=0x12345678                ; Anw-03: Translates to ldr r2, [pc, #8] ?
; This is a pseudo instruction. The assembler disassembles the code into other instructions.
; First we places a constant in a nearby memory address.
; It generates a PC-relative load instruction (LDR).
; We do this so we do not (have to) know the specific memory location, but want to allocate a memory block anyway.
; The program still knows the exact memory address since it is fixed and computed relative to the PC at runtime.
; The eight bytes come from the fact that the PC always points two instructions ahead of the currently executing instruction
; and every ARM instruction being 4 bytes long.
; offset = pool_address - (address_of_LDR_instruction + 8)

; Zugriff auf Variable
                ldr   r0,=VariableA                 ; Anw-04: Loads memory address of VariableA into register 0.
                ldrh  r1,[r0]                       ; Anw-05: Loads the halfword/value stored at the memory address of VariableA into register 1.
                ldr   r2,[r0]                       ; Anw-06: Same for register 2.
                str   r2,[r0,#VariableC-VariableA]  ; Anw-07: Stores the value of VariableA (currently in register 2) in VariableC so at the memory location of VariableC.

; Zugriff auf Felder (Speicherzellen)
                ldr   r0,=MeinHalbwortFeld          ; Anw-08: Loads memory address of MeinHalbwortFeld into register 0.
                ldrh  r1,[r0]                       ; Anw-09: Loads the halfword/value stored at the memory address of MeinHalbwortFeld into register 1.
                ldrh  r2,[r0,#2]                    ; Anw-10: Loads the halfword/value stored at the memory address of MeinHalbwortFeld offset by two bytes into register 1.
                mov   r3,#10                        ; Anw-11: Loads constant 10 into register 3.
                ldrh  r4,[r0,r3]                    ; Anw-12: Loads the halfword/value stored at the memory address of MeinHalbwortFeld offset by ten bytes (value in register 3) into register 4.

                ldrh  r5,[r0,#2]!                   ; Anw-13: R5 = 3e and diagnostic info.
                ldrh  r6,[r0,#2]!                   ; Anw-14: R6 = -52 and diagnostic info.
                strh  r6,[r0,#2]!                   ; Anw-15: R6 = Store -52 in 16 bit field.

; Addition und Subtraktion von unsigned / signed Integer-Werten
                ldr  r0,=MeinWortFeld               ; Anw-16
                ldr  r1,[r0]                        ; Anw-17
                ldr  r2,[r0,#4]                     ; Anw-18
                adds r3,r1,r2                       ; Anw-19

                ldr  r4,[r0,#8]                     ; Anw-20
                ldr  r5,[r0,#12]                    ; Anw-21
                subs r6,r4,r5                       ; Anw-22

                ldr  r7,[r0,#16]                    ; Anw-23
                ldr  r8,[r0,#20]                    ; Anw-24
                subs r9,r7,r8                       ; Anw-25

                ; ldr  r0,=MeinTextFeld             ; Anw-27
forever         b   forever                         ; Anw-26
                ENDP
                END
