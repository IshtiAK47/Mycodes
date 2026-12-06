.MODEL SMALL 
.STACK 100H 
.DATA   
    M      DW 'ENTER A VALUE:$'  ; Prompt to enter a value 
    M1     DB 10,13,'THE ENTERED VALUE IS:$' 
    EvenMsg DB 10,13,'THE NUMBER IS EVEN:$'  ; Message for even number 
    OddMsg  DB 10,13,'THE NUMBER IS ODD:$'   ; Message for odd number 
 
.CODE 
 
MAIN PROC  
    MOV AX, @DATA        ; Initialize data segment 
    MOV DS, AX 
 
    ; Display prompt "ENTER A VALUE:" 
    MOV AH, 9 
    LEA DX, M 
    INT 21H 
 
    ; Read the input character 
    MOV AH, 1 
    INT 21H              ; Read character from user input 
    MOV BL, AL           ; Store the input character in BL 
 
    ; Convert ASCII to integer (subtract '0' or 30h) 
    SUB BL, '0' 
 
    ; Display "THE ENTERED VALUE IS:" 
    MOV AH, 9 
    LEA DX, M1 
    INT 21H 
 
    ; Display the entered value (in ASCII) 
    MOV AH, 2 
    MOV DL, BL           ; Convert integer to ASCII by storing in DL 
    ADD DL, '0'          ; Convert back to ASCII 
    INT 21H 
 
    ; Check if the number is even or odd 
pg. 47 
 
    MOV AL, BL           ; Load the number into AL 
    AND AL, 1            ; Check if the least significant bit is 0 or 1 
    JZ EvenLabel         ; Jump to EvenLabel if AL is 0 (even number) 
 
    ; Odd number message 
    MOV AH, 9 
    LEA DX, OddMsg 
    INT 21H 
    JMP ExitProgram      ; Skip even message 
 
EvenLabel: 
    ; Even number message 
    MOV AH, 9 
    LEA DX, EvenMsg 
    INT 21H 
 
ExitProgram: 
    ; Exit the program 
    MOV AH, 4CH 
    INT 21H 
MAIN ENDP 
 
END MAIN 