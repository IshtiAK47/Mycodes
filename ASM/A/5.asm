.model small 
.stack 100h 
 
.data 
    msg db 13,10, 'Enter two decimal number (greater one first) : $' 
    msg1 db 13,10, 'THE SUBTRACT OF ', '$' 
    msg2 db ' and ', '$' 
    msg3 db ' IS : ', '$' 
 
.code 
main: 
    mov ax, @data 
    mov ds, ax 
 
    ; Display message 
    mov dx, offset msg 
    mov ah, 09h 
    int 21h 
 
    ; (a) Display '?' 
    mov ah, 02h 
    mov dl, '?' 
    int 21h 
 
    ; New line after '?' 
    mov dl, 13 
    int 21h 
    mov dl, 10 
    int 21h 
 
    ; (b) Read first digit 
    mov ah, 01h 
    int 21h 
    sub al, '0' 
    mov bl, al  ; first digit in BL 
 
    ; Read space 
pg. 14 
 
    mov ah, 01h 
    int 21h 
 
    ; Read second digit 
    mov ah, 01h 
    int 21h 
    sub al, '0' 
    mov bh, al  ; second digit in BH 
 
    ; Subtract them (Assume: BL >= BH) 
    mov al, bl 
    sub al, bh 
    mov cl, al  ; store result in CL 
 
    ; (c) Display message and result 
    ; New line 
    mov dl, 13 
    mov ah, 02h 
    int 21h 
    mov dl, 10 
    int 21h 
 
    ; Print "THE SUBTRACT OF " 
    mov dx, offset msg1 
    mov ah, 09h 
    int 21h 
 
    ; Print first digit 
    mov al, bl 
    add al, '0' 
    mov dl, al 
    mov ah, 02h 
    int 21h 
 
    ; Print " and " 
    mov dx, offset msg2 
    mov ah, 09h 
    int 21h 
 
    ; Print second digit 
    mov al, bh 
    add al, '0' 
    mov dl, al 
    mov ah, 02h 
    int 21h 
pg. 15 
 
 
    ; Print " IS : " 
    mov dx, offset msg3 
    mov ah, 09h 
    int 21h 
 
    ; Print result 
    mov al, cl 
    add al, '0' 
    mov dl, al 
    mov ah, 02h 
    int 21h 
 
    ; Exit 
    mov ah, 4Ch 
    int 21h 
 
end main