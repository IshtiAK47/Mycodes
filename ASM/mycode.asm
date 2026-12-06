.MODEL SMALL
.STACK 100H
.DATA
    prompt DB 'Enter text: $'
    input  DB 100, ?, 100 DUP(?)   
    output DB 13, 10, 'You entered: $'

.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX

    ; Show prompt
    LEA DX, prompt
    MOV AH, 09H
    INT 21H

    ; Read input
    LEA DX, input
    MOV AH, 0AH
    INT 21H

    ; Show output message
    LEA DX, output
    MOV AH, 09H
    INT 21H

    ; Print input
    MOV SI, offset input + 2    ; input starts at offset 2
    MOV CL, input[1]            ; number of characters entered
    XOR CH, CH

PRINT:
    MOV DL, [SI]
    MOV AH, 02H
    INT 21H
    INC SI
    LOOP PRINT

    ; Exit
    MOV AH, 4CH
    INT 21H

END MAIN
