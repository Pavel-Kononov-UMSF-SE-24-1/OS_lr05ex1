.386
.model flat, stdcall
option casemap :none

; Include definitions for external Windows functions
; -------------------------------------------------
ExitProcess PROTO :DWORD
MessageBoxA PROTO :DWORD, :DWORD, :DWORD, :DWORD

; Linker directives to include standard libraries
; -------------------------------------------------
includelib kernel32.lib
includelib user32.lib

.data
    ; Input variables (Modify these to test different cases)
    x DWORD 10      ; The number to check
    a DWORD 3       ; First divisor
    b DWORD 5       ; Second divisor

    ; Output strings
    msgYes      DB "Yes", 0
    msgNo       DB "No", 0
    caption     DB "Result Task 13", 0

.code
main PROC
    ; -------------------------------------------------
    ; Step 1: Check if x is divisible by a
    ; -------------------------------------------------
    mov eax, x      ; Move x into accumulator (EAX)
    xor edx, edx    ; Clear EDX register (required for division)
    div a           ; Divide EAX by a. Result in EAX, Remainder in EDX
    
    cmp edx, 0      ; Compare remainder with 0
    je  IsDivisible ; If remainder is 0, jump to IsDivisible label (OR condition met)

    ; -------------------------------------------------
    ; Step 2: Check if x is divisible by b (only if step 1 failed)
    ; -------------------------------------------------
    mov eax, x      ; Move x into accumulator again
    xor edx, edx    ; Clear EDX again
    div b           ; Divide EAX by b
    
    cmp edx, 0      ; Compare remainder with 0
    je  IsDivisible ; If remainder is 0, jump to IsDivisible

    ; -------------------------------------------------
    ; Case: Not divisible by either (Neither a nor b)
    ; -------------------------------------------------
    invoke MessageBoxA, 0, addr msgNo, addr caption, 0
    jmp Finish      ; Skip the "Yes" block

IsDivisible:
    ; -------------------------------------------------
    ; Case: Divisible by a OR b
    ; -------------------------------------------------
    invoke MessageBoxA, 0, addr msgYes, addr caption, 0

Finish:
    ; Exit the program
    invoke ExitProcess, 0
main ENDP
END main