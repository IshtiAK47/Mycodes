.model small   
.stack 100h   
.data   
a db 'Enter a digit with sign (-9 to 9) :  $' 
b db 10,13, 'Absolute Value :  $'   
.code   
main proc   
    mov ax, @data   
    mov ds, ax   
     
    mov ah,9 
    lea dx,a 
    int 21h 
     
    mov ah,1 
    int 21h 
    mov bl,al  
     
    mov ah,1 
    int 21h 
    mov bh,al 
     
    mov ah,9 
    lea dx,b 
    int 21h 
     
    cmp bl,'-' 
    jne print_data 
     
    print_data: 
    mov ah,2 
    mov dl,bh 
    int 21h 
    
    exit: 
    mov ah, 4ch      
    int 21h   
main endp   
end main   
