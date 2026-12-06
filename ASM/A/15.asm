.model small 
.stack 100h 
 
.data 
    prompt_msg      DB 'ENTER A STRING OF CAPITAL LETTERS:$' 
    result_msg      DB 0Ah, 0Dh, 'THE LONGEST CONSECUTIVELY INCREASING STRING 
IS:$' 
    no_sequence_msg DB 0Ah, 0Dh, 'No valid increasing sequence found or input is empty.$' 
 
    input_buffer    DB 82, ?, 82 DUP('$') 
    longest_seq_buffer DB 81 DUP('$') 
 
    longest_length  DW 0 
    current_length  DW 0 
    longest_start_ptr DW 0 
    current_start_ptr DW 0 
 
.code 
main proc 
    MOV AX, @DATA 
    MOV DS, AX 
 
    ; Display prompt 
    MOV AH, 09h 
    LEA DX, prompt_msg 
    INT 21h 
 
    ; Read input 
    MOV AH, 0Ah 
    LEA DX, input_buffer 
    INT 21h 
 
    ; New line after input 
pg. 41 
 
    MOV AH, 02h 
    MOV DL, 0Dh 
    INT 21h 
    MOV DL, 0Ah 
    INT 21h 
 
    ; Get actual length 
    MOV CL, input_buffer[1] 
    MOV CH, 0 
 
    ; Handle empty string 
    CMP CX, 0 
    JE  display_no_sequence 
 
    ; Initialize SI to string start and current_start_ptr 
    LEA SI, input_buffer + 2 
    MOV current_start_ptr, SI 
 
processing_loop: 
    CMP CX, 0 
    JE  end_processing_loop 
 
    MOV AL, [SI] ; Current character 
 
    ; Validate character (A-Z) 
    CMP AL, 'A' 
    JL  reset_and_advance 
    CMP AL, 'Z' 
    JG  reset_and_advance 
 
    ; Check if first char of sequence or consecutive 
    CMP current_length, 0 
    JNE check_consecutive ; If not first char, check if consecutive 
 
    ; New sequence start 
    MOV current_length, 1 
    MOV current_start_ptr, SI 
    JMP update_longest_check 
 
check_consecutive: 
    MOV BL, [SI-1] ; Previous character 
    INC BL         ; (Previous + 1) 
    CMP AL, BL     ; Is current char == (previous + 1)? 
    JE  continue_sequence 
 
pg. 42 
 
    ; Not consecutive, start new sequence 
    MOV current_length, 1 
    MOV current_start_ptr, SI 
    JMP update_longest_check 
 
continue_sequence: 
    INC current_length 
 
update_longest_check: 
    MOV AX, current_length 
    CMP AX, longest_length 
    JLE advance_pointers ; If current_length <= longest_length, no update 
 
    ; Update longest 
    MOV longest_length, AX 
    MOV BX, current_start_ptr 
    MOV longest_start_ptr, BX 
 
advance_pointers: 
    INC SI 
    DEC CX 
    JMP processing_loop 
 
reset_and_advance: 
    MOV current_length, 0 ; Reset current sequence 
    JMP advance_pointers  ; Move to next char 
 
end_processing_loop: 
    ; Display result 
    CMP longest_length, 0 
    JE  display_no_sequence 
 
    MOV AH, 09h 
    LEA DX, result_msg 
    INT 21h 
 
    ; Copy longest sequence 
    MOV SI, longest_start_ptr 
    LEA DI, longest_seq_buffer 
    MOV CX, longest_length 
 
copy_loop: 
    CMP CX, 0 
    JE  end_copy_loop 
    MOV AL, [SI] 
pg. 43 
 
    MOV [DI], AL 
    INC SI 
    INC DI 
    DEC CX 
    JMP copy_loop 
end_copy_loop: 
    MOV BYTE PTR [DI], '$' ; Null-terminate 
 
    ; Display longest sequence 
    MOV AH, 09h 
    LEA DX, longest_seq_buffer 
    INT 21h 
    JMP exit_program 
 
display_no_sequence: 
    MOV AH, 09h 
    LEA DX, no_sequence_msg 
    INT 21h 
 
exit_program: 
    MOV AH, 4Ch 
    INT 21h 
 
main endp 
end main