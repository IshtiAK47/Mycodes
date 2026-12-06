.model small 
.stack 100h 
 
.data 
msg db 'Enter a number (-9 to 9): $' 
a db 13,10, 'Num is Negative (-1)$' 
b db 13,10, 'Num is Zero (0)$' 
c db 13,10, 'Num is Positive (1)$' 
 
.code 
main proc 
    mov ax, @data 
    mov ds, ax 
 
    ; Show prompt 
    mov ah, 09h 
    lea dx, msg 
    int 21h 
 
    ; Read first character 
    mov ah, 01h 
    int 21h 
    mov bl, al     ; Store first char in BL 
 
    cmp bl, '-'    ; Check if negative sign 
    jne read_positive 
 
    ; It's negative number 
    ; Read next character (digit) 
    mov ah, 01h 
    int 21h 
    sub al, '0' 
    cbw             ; Sign extend 
    neg ax          ; Make it negative 
    jmp check_sign 
 
read_positive: 
    sub bl, '0'  
 
    mov al, bl 
    cbw             ; Sign extend to AX 
 
check_sign: 
    cmp ax, 0 
    jl is_negative 
    je is_zero 
 
is_positive: 
    mov bx, 1 
    mov ah, 09h 
    lea dx, c 
    int 21h 
    jmp exit 
 
is_zero: 
    mov bx, 0 
    mov ah, 09h 
    lea dx, b 
    int 21h 
    jmp exit 
 
is_negative: 
    mov bx, -1 
    mov ah, 09h 
    lea dx, a 
    int 21h 
    jmp exit 
 
exit: 
    mov ah, 4Ch 
    int 21h 
main endp 
end main