;=====================================================================
; Project  : MASM-P06 - Legacy ASCII Record Recovery Utility
; Course   : Computer Organization and Architecture (COA) - Fall 2026
; Team     : Team 17
; Platform : 32-bit x86 (IA-32), Microsoft MASM, Visual Studio, Irvine32


INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

.data

sourceRecord    BYTE "321CBA",0

RECORD_LEN = 6                                      ; characters in a record
PREFIX_LEN = 4                                      ; length of "ID: " prefix

recoveredCode   BYTE RECORD_LEN+1 DUP(0)            ; 7 bytes: 6 chars + NUL
formattedRecord BYTE "ID: ", RECORD_LEN+1 DUP(0)    ; 11 bytes: "ID: " + 6 chars + NUL
asciiChecksum   WORD 0                              ; sum of the 6 ASCII values

titleMsg        BYTE "LEGACY ASCII RECORD RECOVERY UTILITY",0
lblSource       BYTE "Source record: ",0
lblRecovered    BYTE "Recovered code: ",0
lblFormatted    BYTE "Formatted record: ",0
lblChecksum     BYTE "ASCII checksum: ",0

.code
main PROC

    mov  esi, OFFSET sourceRecord + RECORD_LEN - 1  ; last source char (index 5)
    mov  edi, OFFSET recoveredCode                  ; recoveredCode[0]
    mov  ebx, OFFSET formattedRecord + PREFIX_LEN   ; formattedRecord[4]
    mov  ecx, RECORD_LEN                            ; loop count = 6
    mov  ax, 0                                      ; checksum accumulator

ReverseLoop:
    movzx dx, BYTE PTR [esi]        ; read char backward
    mov  [edi], dl                  ; store forward in recoveredCode
    mov  [ebx], dl                  ; insert after "ID: " in formattedRecord
    add  ax, dx                     ; accumulate ASCII value of the character
    dec  esi                        ; move source pointer backward
    inc  edi                        ; move recoveredCode pointer forward
    inc  ebx                        ; move formattedRecord pointer forward
    loop ReverseLoop                

    mov  asciiChecksum, ax
    mov  BYTE PTR recoveredCode[RECORD_LEN], 0
    mov  BYTE PTR formattedRecord[PREFIX_LEN + RECORD_LEN], 0

resultsReady:
    nop                             ;  for debugging


    mov  edx, OFFSET titleMsg
    call WriteString
    call Crlf
    call Crlf

    mov  edx, OFFSET lblSource
    call WriteString
    mov  edx, OFFSET sourceRecord
    call WriteString
    call Crlf

    mov  edx, OFFSET lblRecovered
    call WriteString
    mov  edx, OFFSET recoveredCode
    call WriteString
    call Crlf

    mov  edx, OFFSET lblFormatted
    call WriteString
    mov  edx, OFFSET formattedRecord
    call WriteString
    call Crlf

    mov  edx, OFFSET lblChecksum
    call WriteString
    movzx eax, asciiChecksum
    call WriteDec
    call Crlf

evidenceReady:
    nop

    exit

main ENDP
END main
