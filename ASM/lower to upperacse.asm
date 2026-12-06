.MODEL SMALL
.STACK 100H
.CODE

MAIN PROC
    MOV AH, 1         ; Function 1: Read character
    INT 21H
    MOV BL, AL        ; Store input character in BL

    SUB BL, 32        ; Convert to uppercase (only if it's lowercase)

    ; Print newline (CR + LF)
    MOV AH, 2
    MOV DL, 13        ; Carriage Return
    INT 21H
    MOV DL, 10        ; Line Feed
    INT 21H

    ; Print uppercase character
    MOV AH, 2
    MOV DL, BL
    INT 21H

    ; Exit program
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN
