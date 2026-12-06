.model small 
.stack 100h 
 
.data 
    msg db 'Enter Two Numbers : $' 
    newline db 13,10, '$' 
    msg1 db 13,10, 'Before swapping: ', '$' 
    msg2 db 13,10, 'After swapping: ', '$' 
 
.code 
main: 
    mov ax, @data 
    mov ds, ax 
 
    ; Display input msg 
    mov dx, offset msg 
    mov ah, 09h 
    int 21h 
 
    ; Read first number (single digit) 
    mov ah, 01h 
    int 21h 
    sub al, '0'        ; Convert ASCII to number 
    mov bl, al         ; store first number in BL 
 
    ; Read space or separator 
    mov ah, 01h 
    int 21h 
 
    ; Read second number (single digit) 
    mov ah, 01h 
    int 21h 
    sub al, '0'        ; Convert ASCII to number 
    mov bh, al         ; store second number in BH 
 
    ; Print newline 
    mov dx, offset newline 
    mov ah, 09h 
    int 21h 
pg. 22 
 
 
    ; Print before swapping message 
    mov dx, offset msg1 
    mov ah, 09h 
    int 21h 
 
    ; Print first number before swapping 
    mov al, bl 
    add al, '0' 
    mov dl, al 
    mov ah, 02h 
    int 21h 
 
    ; Print space 
    mov dl, ' ' 
    mov ah, 02h 
    int 21h 
 
    ; Print second number before swapping 
    mov al, bh 
    add al, '0' 
    mov dl, al 
    mov ah, 02h 
    int 21h 
 
    ; Swap BL and BH 
    xchg bl, bh 
 
    ; Print newline 
    mov dx, offset newline 
    mov ah, 09h 
    int 21h 
 
    ; Print after swapping message 
    mov dx, offset msg2 
    mov ah, 09h 
    int 21h 
 
    ; Print first number after swapping 
    mov al, bl 
    add al, '0' 
    mov dl, al 
    mov ah, 02h 
    int 21h 
 
pg. 23 
 
    ; Print space 
    mov dl, ' ' 
    mov ah, 02h 
    int 21h 
 
    ; Print second number after swapping 
    mov al, bh 
    add al, '0' 
    mov dl, al 
    mov ah, 02h 
    int 21h 
 
    ; Exit program 
    mov ah, 4Ch 
    int 21h 
 
end main 