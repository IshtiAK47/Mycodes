.model small 
.stack 100h 
 
.data 
    msg db 'Enter Three Initials : $'   ; Message for input 
 
.code 
main: 
    mov ax, @data 
    mov ds, ax 
 
    ; Display  message 
    mov dx, offset msg 
    mov ah, 09h 
    int 21h 
 
    ; --- Read First Initial --- 
    mov ah, 01h 
    int 21h 
    mov bl, al      ; Save in BL 
 
    ; --- Read Second Initial --- 
    mov ah, 01h 
    int 21h 
    mov bh, al      ; Save in BH 
 
    ; --- Read Third Initial --- 
    mov ah, 01h 
    int 21h 
    mov cl, al      ; Save in CL 
 
    ; Print newline before displaying initials 
    call newline 
 
    ; Display First Initial 
    mov dl, bl 
pg. 17 
 
    call print_char_with_newline 
 
    ; Display Second Initial 
    mov dl, bh 
    call print_char_with_newline 
 
    ; Display Third Initial 
    mov dl, cl 
    call print_char_with_newline 
 
    ; Exit 
    mov ah, 4Ch 
    int 21h 
 
; Subroutine: print_char_with_newline 
; Prints DL followed by newline 
print_char_with_newline: 
    mov ah, 02h 
    int 21h         ; Print character in DL 
    call newline 
    ret 
 
; Subroutine: newline 
; Prints carriage return and line feed 
newline: 
    mov ah, 02h 
    mov dl, 0Dh     ; Carriage return 
    int 21h 
    mov dl, 0Ah     ; Line feed 
    int 21h 
    ret 
end main