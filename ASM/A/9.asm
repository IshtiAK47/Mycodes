.model small 
.stack 100h 
 
.data 
    msg1 db 13, 10, 'Enter 4-digit HEX number: $' 
    msg2 db 13, 10, 'Decimal equivalent is: $' 
    hexInput db 4 dup(?) 
    result dw ? 
 
.code 
main: 
    mov ax, @data 
    mov ds, ax 
 
    ; Display massage 
    mov dx, offset msg1 
    mov ah, 09h 
    int 21h 
 
    ; Read 4 hex digits and convert each 
    mov si, 0 
    mov cx, 4 
    xor ax, ax          ; clear ax to store final result 
read_loop: 
    mov ah, 01h         ; read character 
    int 21h 
    mov hexInput[si], al 
    call hex_to_dec     ; convert AL to numeric 
    shl ax, 4           ; shift left previous value (AX *= 16) 
    or result, ax       ; build result 
    inc si 
    loop read_loop 
 
    ; Correct value now in result 
    mov dx, offset msg2 
    mov ah, 09h 
    int 21h 
pg. 25 
 
 
    mov ax, result 
    call print_decimal 
 
    ; Exit 
    mov ah, 4Ch 
    int 21h 
 
; Convert ASCII hex (in AL) to decimal value (0-15) 
hex_to_dec proc 
    cmp al, '0' 
    jl invalid 
    cmp al, '9' 
    jle is_digit 
    cmp al, 'A' 
    jl invalid 
    cmp al, 'F' 
    jle is_upper 
    cmp al, 'a' 
    jl invalid 
    cmp al, 'f' 
    jle is_lower 
    jmp invalid 
 
is_digit: 
    sub al, '0' 
    ret 
 
is_upper: 
    sub al, 'A' 
    add al, 10 
    ret 
 
is_lower: 
    sub al, 'a' 
    add al, 10 
    ret 
 
invalid: 
    mov al, 0 
    ret 
hex_to_dec endp 
 
; Print decimal number in AX 
print_decimal proc 
pg. 26 
 
    mov cx, 0 
    mov bx, 10 
convert_loop: 
    xor dx, dx 
    div bx 
    push dx 
    inc cx 
    cmp ax, 0 
    jne convert_loop 
 
print_loop: 
    pop dx 
    add dl, '0' 
    mov ah, 02h 
    int 21h 
    loop print_loop 
    ret 
print_decimal endp 
end main