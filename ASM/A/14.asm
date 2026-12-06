.model small 
.stack 100h 
 
.data 
msg1 db 13,10,'Enter a HEX digit (0-9, A-F): $' 
msg2 db 13,10,'Decimal value: $' 
msg3 db 13,10,'Invalid input. Try again.$' 
msg4 db 13,10,'Do you want to try again? (Y/N): $' 
newline db 13,10,'$' 
 
.code 
main: 
    mov ax, @data 
    mov ds, ax 
 
start: 
    ; Show prompt 
    mov ah, 09h 
    lea dx, msg1 
    int 21h 
 
    ; Get character 
    mov ah, 01h 
    int 21h 
    mov bl, al  ; Store input in BL 
 
    ; Check if input is 0-9 
    cmp bl, '0' 
    jb invalid_input 
    cmp bl, '9' 
    jbe hex_digit 
 
    ; Check if A-F 
    cmp bl, 'A' 
    jb lower_check 
 
 
    cmp bl, 'F' 
    jbe hex_letter 
 
lower_check: 
    ; Check if a-f 
    cmp bl, 'a' 
    jb invalid_input 
    cmp bl, 'f' 
    ja invalid_input 
 
    ; Valid lowercase a-f 
    sub bl, 'a' 
    add bl, 10 
    jmp show_decimal 
 
hex_digit: 
    sub bl, '0' 
    jmp show_decimal 
 
hex_letter: 
    sub bl, 'A' 
    add bl, 10 
    jmp show_decimal 
 
invalid_input: 
    ; Show error and repeat 
    mov ah, 09h 
    lea dx, msg3 
    int 21h 
    jmp start 
 
show_decimal: 
    ; Print message 
    mov ah, 09h 
    lea dx, msg2 
    int 21h 
 
    ; Print value in decimal (BL) 
    mov al, bl 
    call print_decimal 
 
    ; Ask to continue 
    mov ah, 09h 
    lea dx, msg4 
    int 21h 

 
 
    mov ah, 01h 
    int 21h 
    cmp al, 'y' 
    je start 
    cmp al, 'Y' 
    je start 
 
    ; Exit 
    mov ah, 4Ch 
    int 21h 
 
; Print Decimal Procedure 
; AL = number 0–255 
print_decimal proc 
    xor ah, ah 
    mov cx, 0 
    mov bx, 10 
 
divide_loop: 
    xor dx, dx 
    div bx 
    push dx 
    inc cx 
    cmp ax, 0 
    jne divide_loop 
 
print_loop: 
    pop dx 
    add dl, '0' 
    mov ah, 02h 
    int 21h 
    loop print_loop 
    ret 
print_decimal endp