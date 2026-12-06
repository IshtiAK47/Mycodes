.model small 
.stack 100h 
 
.data 
    rowCount db 10 
    colCount db 10 
 
.code 
main: 
    mov ax, @data 
    mov ds, ax 
 
    mov cx, 10         ; outer loop - 10 rows 
outer_loop: 
    push cx            ; save outer loop counter 
 
    mov cx, 10         ; inner loop - 10 columns 
inner_loop: 
    mov ah, 02h 
    mov dl, '*'        ; print '*' 
    int 21h 
 
    loop inner_loop    ; repeat for columns 
 
    ; print newline (carriage return + line feed) 
    mov ah, 02h 
    mov dl, 13         ; carriage return 
    int 21h 
    mov dl, 10         ; line feed 
    int 21h 
 
    pop cx             ; restore outer loop counter 
    loop outer_loop    ; repeat for rows 
    ; exit program 
    mov ah, 4Ch 
    int 21h 
end main