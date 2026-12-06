.model small 
.stack 100h 
 
.data 
    msg0 db 13,10, 'Enter two decimal numbers : $' 
    msg1 db 13,10, 'THE SUM OF ', '$' 
    msg2 db ' and ', '$' 
    msg3 db ' IS : ', '$' 
 
.code 
 main: 
    mov ax, @data 
    mov ds, ax 
 
    ; Show input message 
    lea dx, msg0 
    mov ah, 09h 
    int 21h 
 
    ; (a) Display '?' 
    mov ah, 02h 
    mov dl, '?' 
    int 21h 
 
    ; Newline after '?' 
    mov dl, 13    ; carriage return 
    int 21h 
    mov dl, 10    ; line feed 
    int 21h 
 
    ; (b) Read first digit 
    mov ah, 01h 
    int 21h 
    sub al, '0' 
    mov bl, al    ; BL = digit1 
pg. 10 
 
 
    ; Read space or separator (ignored) 
    mov ah, 01h 
    int 21h 
 
    ; Read second digit 
    mov ah, 01h 
    int 21h 
    sub al, '0' 
    mov bh, al    ; BH = digit2 
 
    ; Add them 
    mov al, bl 
    add al, bh 
    mov cl, al    ; CL = sum 
 
    ; (c) Print result on new line 
    mov dl, 13 
    mov ah, 02h 
    int 21h 
    mov dl, 10 
    int 21h 
 
    ; Print msg1 = "THE SUM OF " 
    lea dx, msg1 
    mov ah, 09h 
    int 21h 
 
    ; Print digit1 
    mov al, bl 
    add al, '0' 
    mov dl, al 
    mov ah, 02h 
    int 21h 
 
    ; Print msg2 = " and " 
    lea dx, msg2 
    mov ah, 09h 
    int 21h 
 
    ; Print digit2 
    mov al, bh 
    add al, '0' 
    mov dl, al 
    mov ah, 02h 
pg. 11 
 
    int 21h 
 
    ; Print msg3 = " IS : " 
    lea dx, msg3 
    mov ah, 09h 
    int 21h 
 
    ; Print sum 
    mov al, cl 
    add al, '0' 
    mov dl, al 
    mov ah, 02h 
    int 21h 
 
    ; Exit program 
    mov ah, 4Ch 
    int 21h 
 
end main