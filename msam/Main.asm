;=====================================================================
; Project  : MASM-P06 - Legacy ASCII Record Recovery Utility
; Course   : Computer Organization and Architecture (COA) - Fall 2026
; Team     : Team NN
; Platform : 32-bit x86 (IA-32), Microsoft MASM, Visual Studio, Irvine32
;
; Description:
;   Reverses a six-character ASCII record stored in reverse order in
;   memory (leaving sourceRecord unmodified), inserts the recovered
;   code after the "ID: " prefix in formattedRecord, guarantees null
;   termination on both output strings, and computes the additive
;   16-bit ASCII checksum of the six visible characters.
;
; Permitted instructions used (Chapters 1-4 syllabus compliant):
;   MOV, MOVZX, ADD, INC, DEC, LOOP, CALL, NOP (+ exit macro)
;
; Register Usage Summary:
;   Register | Role
;   ---------|--------------------------------------------------------
;   ESI      | Source pointer traversing sourceRecord backward (5 -> 0)
;   EDI      | Destination pointer traversing recoveredCode forward (0 -> 5)
;   EBX      | Destination pointer traversing formattedRecord+4 forward (4 -> 9)
;   ECX      | Fixed-count LOOP counter (initialized to RECORD_LEN = 6)
;   AX       | 16-bit accumulator for the additive ASCII checksum
;   DX / DL  | Zero-extended 16-bit character value (DL = ASCII byte)
;   EDX      | String offset argument for Irvine32 WriteString calls
;   EAX      | Zero-extended 32-bit checksum argument for WriteDec
;=====================================================================

INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

.data
; --------------------------------------------------------------------
; Input variables and arrays
;   To run another public test case (T02-T08), replace ONLY the
;   sourceRecord declaration below, leave all .code instructions
;   unchanged, rebuild, and run. Restore T01 ("321CBA",0) before
;   final submission.
; --------------------------------------------------------------------
sourceRecord    BYTE "321CBA",0                     ; T01 default (never modified)

; --------------------------------------------------------------------
; Symbolic constants
; --------------------------------------------------------------------
RECORD_LEN = 6                                      ; visible characters in a record
PREFIX_LEN = 4                                      ; length of "ID: " prefix

; --------------------------------------------------------------------
; Result variables and arrays
; --------------------------------------------------------------------
recoveredCode   BYTE RECORD_LEN+1 DUP(0)            ; 7 bytes: 6 chars + NUL
formattedRecord BYTE "ID: ", RECORD_LEN+1 DUP(0)    ; 11 bytes: "ID: " + 6 chars + NUL
asciiChecksum   WORD 0                              ; 16-bit sum of the 6 ASCII values

; --------------------------------------------------------------------
; Output labels
; --------------------------------------------------------------------
titleMsg        BYTE "LEGACY ASCII RECORD RECOVERY UTILITY",0
lblSource       BYTE "Source record: ",0
lblRecovered    BYTE "Recovered code: ",0
lblFormatted    BYTE "Formatted record: ",0
lblChecksum     BYTE "ASCII checksum: ",0

.code
main PROC
    ; ---------------------------------
    ; Stage 1: Initialize registers
    ; ---------------------------------
    mov  esi, OFFSET sourceRecord + RECORD_LEN - 1  ; ESI -> last source char (index 5)
    mov  edi, OFFSET recoveredCode                  ; EDI -> recoveredCode[0]
    mov  ebx, OFFSET formattedRecord + PREFIX_LEN   ; EBX -> formattedRecord[4]
    mov  ecx, RECORD_LEN                            ; fixed loop count = 6
    mov  ax, 0                                      ; AX = checksum accumulator

    ; ---------------------------------
    ; Stage 2: Perform core calculations
    ; ---------------------------------
ReverseLoop:
    movzx dx, BYTE PTR [esi]        ; read char backward, zero-extend to 16 bits
    mov  [edi], dl                  ; store forward in recoveredCode
    mov  [ebx], dl                  ; insert after "ID: " in formattedRecord
    add  ax, dx                     ; accumulate ASCII value of the character
    dec  esi                        ; move source pointer backward
    inc  edi                        ; move recoveredCode pointer forward
    inc  ebx                        ; move formattedRecord pointer forward
    loop ReverseLoop                ; ECX-- ; repeat while ECX != 0

    ; ---------------------------------
    ; Stage 3: Complete result storage
    ; ---------------------------------
    mov  asciiChecksum, ax
    mov  BYTE PTR recoveredCode[RECORD_LEN], 0
    mov  BYTE PTR formattedRecord[PREFIX_LEN + RECORD_LEN], 0

resultsReady:
    nop                             ; <-- set breakpoint here for debugger evidence

    ; ---------------------------------
    ; Stage 4: Display computed results
    ; ---------------------------------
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

    exit
main ENDP
END main
