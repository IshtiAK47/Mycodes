.model small 
.stack 100h 
 
.data 
msg1 db "Enter The Lowercase letter : $" 
newline db 13,10,"$" 
 
.code 
main: 
    mov ax, @data 
    mov ds, ax 
    ; Display massage 
    mov dx, offset msg1 
    mov ah, 09h 
    int 21h 
    ; Input character 
    mov ah, 01h 
    int 21h 
    mov bl, al    ; store input character 
 
    ; Print newline 
    mov dx, offset newline 
    mov ah, 09h 
    int 21h 
    ; Convert to uppercase 
    sub bl, 32    ; 'a' - 'A' = 32 
 
    ; Display uppercase letter 
    mov dl, bl 
    mov ah, 02h 
    int 21h 
 
    ; Exit 
    mov ah, 4ch 
    int 21h 
end main