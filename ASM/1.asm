.model small
.stack 100h
.data
msg db 'Enter a Single character: $'
newline db 13,10,'$'

.code
main:
mov ax.@data
mov ds,ax

mov dx,offset msg
mov ah, 09h
int 21h


