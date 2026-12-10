bits 64
section .note.GNU-stack noalloc noexec nowrite progbits

; Outside oneline comment

global main
extern printf

section .rodata
	PAYLOAD db "bits 64%1$csection .note.GNU-stack noalloc noexec nowrite progbits%1$c%1$c; Outside oneline comment%1$c%1$cglobal main%1$cextern printf%1$c%1$csection .rodata%1$c%2$cPAYLOAD db %3$c%4$s%3$c, 0%1$c%1$csection .text%1$cmain:%1$c%2$c; Inside inline comment%1$c%2$cpush rbp%1$c%2$cmov rbp, rsp%1$c%2$ccall get_payload%1$c%2$cmov rdi, rax%1$c%2$cmov rsi, 10%1$c%2$cmov rdx, 9%1$c%2$cmov rcx, 34%1$c%2$cmov r8, rax%1$c%2$cxor rax, rax%1$c%2$ccall printf wrt ..plt%1$c%2$cleave%1$c%2$cxor rax, rax%1$c%2$cret%1$c%1$cget_payload:%1$c%2$clea rax, [rel PAYLOAD]%1$c%2$cret%1$c", 0

section .text
main:
	; Inside inline comment
	push rbp
	mov rbp, rsp
	call get_payload
	mov rdi, rax
	mov rsi, 10
	mov rdx, 9
	mov rcx, 34
	mov r8, rax
	xor rax, rax
	call printf wrt ..plt
	leave
	xor rax, rax
	ret

get_payload:
	lea rax, [rel PAYLOAD]
	ret
