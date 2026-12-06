.MODEL SMALL 
.STACK 100H 
.DATA   
    M      DW 'ENTER A ASCII DIGIT(0 to 9):$'       ; Prompt for entering an ASCII digit 
    M1     DW 10,13,'THE ENTERED DIGIT WAS:$'     ; Message for displaying entered digit 
    M2     DW 10,13,'THE CORRESPONDING NUMBER IS:$' ; Message to show the 
corresponding number 
    
.CODE 
 
MAIN PROC  
    MOV AX, @DATA        ; Initialize data segment 
    MOV DS, AX    
 
    ; Display prompt "ENTER A ASCII DIGIT:" 
    MOV AH, 9 
    LEA DX, M 
    INT 21H 
 
    ; Read a character from input 
    MOV AH, 1            ; Function 1 (read character from keyboard) 
    INT 21H              ; Read the character into AL register 
    MOV BL, AL           ; Store the entered character (ASCII) in BL 
 
    ; Display "THE ENTERED DIGIT WAS:" 
    MOV AH, 9 
    LEA DX, M1 
    INT 21H 
 
    ; Display the entered digit (in ASCII) 
    MOV AH, 2            ; Function 2 (display character) 
    MOV DL, BL           ; Load the ASCII value of entered digit into DL 
    INT 21H 
 
    ; Convert ASCII digit to number by subtracting '0' (30h) 
    SUB BL, '0'          ; Convert from ASCII to numeric value 
 
    ; Display "THE CORRESPONDING NUMBER IS:" 
    MOV AH, 9 
LEA DX, M2 
INT 21H 
; Display the converted number as a character (convert it back to ASCII) 
ADD BL, '0'          
; Convert the number back to ASCII by adding '0' 
MOV AH, 2            
MOV DL, BL           
INT 21H              
ExitProgram: 
; Exit the program 
MOV AH, 4Ch 
INT 21H 
MAIN ENDP 
END MAIN