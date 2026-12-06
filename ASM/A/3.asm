.model small 
.stack 100h 
 
.data 
msg1 db "Enter The Uppercase letter : $" 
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
 
    ; Convert to lowercase 
    add bl, 32    ; 'A' + 32 = 'a' 
 
    ; Display lowercase letter 
    mov dl, bl 
    mov ah, 02h 
    int 21h 
 
  ; Exit 
    mov ah, 4ch 
    int 21h 
end main 
