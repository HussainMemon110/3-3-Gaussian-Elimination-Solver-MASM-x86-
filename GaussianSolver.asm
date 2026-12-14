INCLUDE Irvine32.inc

.data

    a11 DD ?
    b11 DD ?
    c11 DD ?
    d1  DD ?

    a21 DD ?
    b21 DD ?
    c21 DD ?
    d2  DD ?

    a31 DD ?
    b31 DD ?
    c31 DD ?
    d3  DD ?

    f2 DD ?
    f3 DD ?

    xVal DD ?
    yVal DD ?
    zVal DD ?

    temp DD ?
    numerator DD ?
    denominator DD ?
    gcdVal DD ?
    remVal DD ?
    signVal DD ?

    msg1 BYTE "Enter 12 positive values row by row:",0
    msg2 BYTE "After Column 1:",0
    msg3 BYTE "After Column 2:",0
    msg4 BYTE "After Column 3:",0
    msg5 BYTE "Final Solution:",0

    msg6 BYTE "X = ",0
    msg7 BYTE "Y = ",0
    msg8 BYTE "Z = ",0

    msg9 BYTE "Unique Solution!",0
    msg10 BYTE "No Solution!",0
    msg11 BYTE "Infinite Solutions!",0
    msg12 BYTE "Zero Pivot Error!",0
    msg13 BYTE "ORIGINAL AUGMENTED MATRIX",0

    msg14 BYTE "R2 = a11 * R2 - a21 * R1",0
    msg15 BYTE "R3 = a11 * R3 - a31 * R1",0
    msg16 BYTE "R1 = b21 * R1 - b11 * R2",0
    msg17 BYTE "R3 = b21 * R3 - b31 * R2",0
    msg18 BYTE "R1 = c31 * R1 - c11 * R3",0
    msg19 BYTE "R2 = c31 * R2 - c21 * R3",0

    msg20 BYTE "SWAPPING ROW 1 AND ROW 2",0
    msg21 BYTE "SWAPPING ROW 1 AND ROW 3",0
    msg22 BYTE "SWAPPING ROW 2 AND ROW 3",0

    msg23 BYTE "MAKING PIVOT 1 IN ROW 1",0
    msg24 BYTE "MAKING PIVOT 1 IN ROW 2",0
    msg25 BYTE "MAKING PIVOT 1 IN ROW 3",0

    spaceStr BYTE "    ",0
    barStr BYTE "  |  ",0
    slashStr BYTE "/",0
    minusStr BYTE "-",0

.code

main PROC

    ; INPUT

    mov edx, OFFSET msg1
    call WriteString
    call Crlf

    call ReadInt
    mov a11, eax
    call ReadInt
    mov b11, eax
    call ReadInt
    mov c11, eax
    call ReadInt
    mov d1, eax

    call ReadInt
    mov a21, eax
    call ReadInt
    mov b21, eax
    call ReadInt
    mov c21, eax
    call ReadInt
    mov d2, eax

    call ReadInt
    mov a31, eax
    call ReadInt
    mov b31, eax
    call ReadInt
    mov c31, eax
    call ReadInt
    mov d3, eax

    ; ORIGINAL MATRIX

    mov edx, OFFSET msg13
    call WriteString
    call Crlf
    call PrintMatrix

    ; COLUMN 1 - CHECK PIVOT

    mov eax, a11
    cmp eax, 0
    jne STARTCOL1

    mov eax, a21
    cmp eax, 0
    jne SWAP12

    mov eax, a31
    cmp eax, 0
    je ERROR

    ; SWAP ROW 1 AND ROW 3

    mov edx, OFFSET msg21
    call WriteString
    call Crlf

    call SwapRows13
    call PrintMatrix

    jmp STARTCOL1

SWAP12:

    mov edx, OFFSET msg20
    call WriteString
    call Crlf

    call SwapRows12
    call PrintMatrix

STARTCOL1:

    ; R2 = a11*R2 - a21*R1

    mov eax, a21
    mov f2, eax

    mov eax, a11
    imul b21
    mov ecx, eax

    mov eax, f2
    imul b11
    sub ecx, eax
    mov b21, ecx

    mov eax, a11
    imul c21
    mov ecx, eax

    mov eax, f2
    imul c11
    sub ecx, eax
    mov c21, ecx

    mov eax, a11
    imul d2
    mov ecx, eax

    mov eax, f2
    imul d1
    sub ecx, eax
    mov d2, ecx

    mov a21, 0

    mov edx, OFFSET msg14
    call WriteString
    call Crlf
    call PrintMatrix

    ; R3 = a11*R3 - a31*R1

    mov eax, a31
    mov f3, eax

    mov eax, a11
    imul b31
    mov ecx, eax

    mov eax, f3
    imul b11
    sub ecx, eax
    mov b31, ecx

    mov eax, a11
    imul c31
    mov ecx, eax

    mov eax, f3
    imul c11
    sub ecx, eax
    mov c31, ecx

    mov eax, a11
    imul d3
    mov ecx, eax

    mov eax, f3
    imul d1
    sub ecx, eax
    mov d3, ecx

    mov a31, 0

    mov edx, OFFSET msg15
    call WriteString
    call Crlf
    call PrintMatrix

    ; COLUMN 2 - CHECK PIVOT

    mov eax, b21
    cmp eax, 0
    jne STARTCOL2

    mov eax, b31
    cmp eax, 0
    je CHECK_TYPE2

    ; SWAP ROW 2 AND ROW 3

    mov edx, OFFSET msg22
    call WriteString
    call Crlf

    call SwapRows23
    call PrintMatrix

STARTCOL2:

    ; R1 = b21*R1 - b11*R2

    mov eax, b11
    mov f2, eax

    mov eax, b21
    imul a11
    mov ecx, eax

    mov eax, f2
    imul a21
    sub ecx, eax
    mov a11, ecx

    mov eax, b21
    imul c11
    mov ecx, eax

    mov eax, f2
    imul c21
    sub ecx, eax
    mov c11, ecx

    mov eax, b21
    imul d1
    mov ecx, eax

    mov eax, f2
    imul d2
    sub ecx, eax
    mov d1, ecx

    mov b11, 0

    mov edx, OFFSET msg16
    call WriteString
    call Crlf
    call PrintMatrix

    ; R3 = b21*R3 - b31*R2

    mov eax, b31
    mov f3, eax

    mov eax, b21
    imul c31
    mov ecx, eax

    mov eax, f3
    imul c21
    sub ecx, eax
    mov c31, ecx

    mov eax, b21
    imul d3
    mov ecx, eax

    mov eax, f3
    imul d2
    sub ecx, eax
    mov d3, ecx

    mov b31, 0

    mov edx, OFFSET msg17
    call WriteString
    call Crlf
    call PrintMatrix

    ; COLUMN 3 - CHECK PIVOT

    mov eax, c31
    cmp eax, 0
    je CHECK_TYPE

    ; R1 = c31*R1 - c11*R3

    mov eax, c11
    mov f2, eax

    mov eax, c31
    imul a11
    mov ecx, eax

    mov eax, f2
    imul a31
    sub ecx, eax
    mov a11, ecx

    mov eax, c31
    imul d1
    mov ecx, eax

    mov eax, f2
    imul d3
    sub ecx, eax
    mov d1, ecx

    mov c11, 0

    mov edx, OFFSET msg18
    call WriteString
    call Crlf
    call PrintMatrix

    ; R2 = c31*R2 - c21*R3

    mov eax, c21
    mov f2, eax

    mov eax, c31
    imul b21
    mov ecx, eax

    mov eax, f2
    imul b31
    sub ecx, eax
    mov b21, ecx

    mov eax, c31
    imul d2
    mov ecx, eax

    mov eax, f2
    imul d3
    sub ecx, eax
    mov d2, ecx

    mov c21, 0

    mov edx, OFFSET msg19
    call WriteString
    call Crlf
    call PrintMatrix

    ; COLUMN 3 COMPLETED

    mov edx, OFFSET msg4
    call WriteString
    call Crlf
    call PrintMatrix

    ; CHECK FINAL PIVOTS

    cmp a11, 0
    je ERROR

    cmp b21, 0
    je CHECK_TYPE2

    cmp c31, 0
    je CHECK_TYPE

    ; MAKE ALL PIVOTS 1

    mov edx, OFFSET msg23
    call WriteString
    call Crlf

    ; R1 = R1 / a11

    mov eax, d1
    mov numerator, eax
    mov eax, a11
    mov denominator, eax
    call PrintFraction
    call Crlf

    mov edx, OFFSET msg24
    call WriteString
    call Crlf

    ; R2 = R2 / b21

    mov eax, d2
    mov numerator, eax
    mov eax, b21
    mov denominator, eax
    call PrintFraction
    call Crlf

    mov edx, OFFSET msg25
    call WriteString
    call Crlf

    ; R3 = R3 / c31

    mov eax, d3
    mov numerator, eax
    mov eax, c31
    mov denominator, eax
    call PrintFraction
    call Crlf

    ; FINAL SOLUTION

    mov edx, OFFSET msg9
    call WriteString
    call Crlf

    mov edx, OFFSET msg5
    call WriteString
    call Crlf

    ; FINAL IDENTITY MATRIX

    mov eax, 1
    call WriteInt
    mov edx, OFFSET spaceStr
    call WriteString
    mov eax, 0
    call WriteInt
    mov edx, OFFSET spaceStr
    call WriteString
    mov eax, 0
    call WriteInt
    mov edx, OFFSET barStr
    call WriteString
    mov eax, d1
    mov numerator, eax
    mov eax, a11
    mov denominator, eax
    call PrintFraction
    call Crlf

    mov eax, 0
    call WriteInt
    mov edx, OFFSET spaceStr
    call WriteString
    mov eax, 1
    call WriteInt
    mov edx, OFFSET spaceStr
    call WriteString
    mov eax, 0
    call WriteInt
    mov edx, OFFSET barStr
    call WriteString
    mov eax, d2
    mov numerator, eax
    mov eax, b21
    mov denominator, eax
    call PrintFraction
    call Crlf

    mov eax, 0
    call WriteInt
    mov edx, OFFSET spaceStr
    call WriteString
    mov eax, 0
    call WriteInt
    mov edx, OFFSET spaceStr
    call WriteString
    mov eax, 1
    call WriteInt
    mov edx, OFFSET barStr
    call WriteString
    mov eax, d3
    mov numerator, eax
    mov eax, c31
    mov denominator, eax
    call PrintFraction
    call Crlf

    mov edx, OFFSET msg6
    call WriteString
    mov eax, d1
    mov numerator, eax
    mov eax, a11
    mov denominator, eax
    call PrintFraction
    call Crlf

    mov edx, OFFSET msg7
    call WriteString
    mov eax, d2
    mov numerator, eax
    mov eax, b21
    mov denominator, eax
    call PrintFraction
    call Crlf

    mov edx, OFFSET msg8
    call WriteString
    mov eax, d3
    mov numerator, eax
    mov eax, c31
    mov denominator, eax
    call PrintFraction
    call Crlf

    exit

    ; CHECK SINGULAR MATRIX

CHECK_TYPE:

    cmp d3, 0
    je INFINITE

    jmp NO_SOLUTION

    ; COLUMN 2 HAS NO PIVOT

CHECK_TYPE2:

    cmp c21, 0
    jne CHECK_SECOND_ROW

    cmp d2, 0
    jne NO_SOLUTION

    cmp c31, 0
    jne INFINITE

    cmp d3, 0
    jne NO_SOLUTION

    jmp INFINITE

CHECK_SECOND_ROW:

    mov eax, c21
    imul d3
    mov temp, eax

    mov eax, c31
    imul d2

    cmp eax, temp
    jne NO_SOLUTION

    jmp INFINITE

NO_SOLUTION:

    mov edx, OFFSET msg10
    call WriteString
    call Crlf
    exit

INFINITE:

    mov edx, OFFSET msg11
    call WriteString
    call Crlf
    exit

ERROR:

    mov edx, OFFSET msg12
    call WriteString
    call Crlf
    exit

main ENDP

; PRINT FRACTION

PrintFraction PROC

    mov eax, numerator
    mov ebx, denominator

    cmp ebx, 0
    jne PF_CHECK

    mov eax, 0
    call WriteInt
    ret

PF_CHECK:

    cmp eax, 0
    jne PF_SIGN

    call WriteInt
    ret

PF_SIGN:

    mov signVal, 0

    cmp eax, 0
    jge PF_DEN_SIGN

    neg eax
    mov signVal, 1

PF_DEN_SIGN:

    cmp ebx, 0
    jge PF_GCD

    neg ebx
    xor signVal, 1

PF_GCD:

    mov numerator, eax
    mov denominator, ebx

    mov eax, numerator
    mov ebx, denominator

PF_GCD_LOOP:

    cmp ebx, 0
    je PF_GCD_DONE

    xor edx, edx
    div ebx
    mov eax, ebx
    mov ebx, edx
    jmp PF_GCD_LOOP

PF_GCD_DONE:

    mov gcdVal, eax

    mov eax, numerator
    xor edx, edx
    div gcdVal
    mov numerator, eax

    mov eax, denominator
    xor edx, edx
    div gcdVal
    mov denominator, eax

    cmp signVal, 0
    je PF_PRINT_NUM

    mov edx, OFFSET minusStr
    call WriteString

PF_PRINT_NUM:

    mov eax, numerator
    call WriteDec

    cmp denominator, 1
    je PF_DONE

    mov edx, OFFSET slashStr
    call WriteString

    mov eax, denominator
    call WriteDec

PF_DONE:

    ret

PrintFraction ENDP

; SWAP ROW 1 AND ROW 2

SwapRows12 PROC

    mov eax, a11
    mov temp, eax
    mov eax, a21
    mov a11, eax
    mov eax, temp
    mov a21, eax

    mov eax, b11
    mov temp, eax
    mov eax, b21
    mov b11, eax
    mov eax, temp
    mov b21, eax

    mov eax, c11
    mov temp, eax
    mov eax, c21
    mov c11, eax
    mov eax, temp
    mov c21, eax

    mov eax, d1
    mov temp, eax
    mov eax, d2
    mov d1, eax
    mov eax, temp
    mov d2, eax

    ret

SwapRows12 ENDP

; SWAP ROW 1 AND ROW 3

SwapRows13 PROC

    mov eax, a11
    mov temp, eax
    mov eax, a31
    mov a11, eax
    mov eax, temp
    mov a31, eax

    mov eax, b11
    mov temp, eax
    mov eax, b31
    mov b11, eax
    mov eax, temp
    mov b31, eax

    mov eax, c11
    mov temp, eax
    mov eax, c31
    mov c11, eax
    mov eax, temp
    mov c31, eax

    mov eax, d1
    mov temp, eax
    mov eax, d3
    mov d1, eax
    mov eax, temp
    mov d3, eax

    ret

SwapRows13 ENDP

; SWAP ROW 2 AND ROW 3

SwapRows23 PROC

    mov eax, a21
    mov temp, eax
    mov eax, a31
    mov a21, eax
    mov eax, temp
    mov a31, eax

    mov eax, b21
    mov temp, eax
    mov eax, b31
    mov b21, eax
    mov eax, temp
    mov b31, eax

    mov eax, c21
    mov temp, eax
    mov eax, c31
    mov c21, eax
    mov eax, temp
    mov c31, eax

    mov eax, d2
    mov temp, eax
    mov eax, d3
    mov d2, eax
    mov eax, temp
    mov d3, eax

    ret

SwapRows23 ENDP

; PRINT MATRIX

PrintMatrix PROC

    mov eax, a11
    call WriteInt
    mov edx, OFFSET spaceStr
    call WriteString

    mov eax, b11
    call WriteInt
    mov edx, OFFSET spaceStr
    call WriteString

    mov eax, c11
    call WriteInt
    mov edx, OFFSET barStr
    call WriteString

    mov eax, d1
    call WriteInt
    call Crlf

    mov eax, a21
    call WriteInt
    mov edx, OFFSET spaceStr
    call WriteString

    mov eax, b21
    call WriteInt
    mov edx, OFFSET spaceStr
    call WriteString

    mov eax, c21
    call WriteInt
    mov edx, OFFSET barStr
    call WriteString

    mov eax, d2
    call WriteInt
    call Crlf

    mov eax, a31
    call WriteInt
    mov edx, OFFSET spaceStr
    call WriteString

    mov eax, b31
    call WriteInt
    mov edx, OFFSET spaceStr
    call WriteString

    mov eax, c31
    call WriteInt
    mov edx, OFFSET barStr
    call WriteString

    mov eax, d3
    call WriteInt
    call Crlf
    call Crlf

    ret

PrintMatrix ENDP

END main
