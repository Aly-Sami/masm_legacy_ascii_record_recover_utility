.386
.model flat
.code

PUBLIC _asm_add

_asm_add PROC
    mov eax, 5
    add eax, 3
    ret
_asm_add ENDP

END