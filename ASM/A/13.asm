.model small   
.stack 100h   
.data   
a db '*$'   
.code   
main proc   
    mov ax, @data   
    mov ds, ax   
 
    mov cx, 80     
   print_stars:   
    mov ah, 9        
    lea dx, a   
    int 21h   
    loop print_stars   
 
    mov ah, 4ch     
    int 21h   
main endp   
end main  