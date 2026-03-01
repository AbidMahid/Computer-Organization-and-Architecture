.MODEL SMALL
.STACK 100H

.DATA
    msg1    DB 'Enter a number: $'
    lessMsg DB 13,10, 'Less than 5$'
    equalMsg DB 13,10, 'Equal to 5$'
    greaterMsg DB 13,10, 'Greater than 5$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Set comparison value
    MOV CL, 5

    ; Show prompt
    LEA DX, msg1
    MOV AH, 09H
    INT 21H

    ; Read one character (number in ASCII)
    MOV AH, 01H
    INT 21H         ; AL contains ASCII digit
    SUB AL, '0'     ; Convert ASCII to numeric value  
    
    ; Compare input (AL) with CL (5)
    CMP AL, CL
    JL LESS_THAN
    JG GREATER_THAN
    JE EQUAL_TO

LESS_THAN:
    LEA DX, lessMsg
    MOV AH, 09H
    INT 21H
    JMP EXIT

GREATER_THAN:
    LEA DX, greaterMsg
    MOV AH, 09H
    INT 21H
    JMP EXIT

EQUAL_TO:
    LEA DX, equalMsg
    MOV AH, 09H
    INT 21H
    JMP EXIT

EXIT:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
