bits 64
section .note.GNU-stack noalloc noexec nowrite progbits

%macro INCLUDE 0
section .rodata
	FTARGET db "Grace_kid.s", 0
	OPNMODE db "w", 0
	PAYLOAD db "bits 64%1$csection .note.GNU-stack noalloc noexec nowrite progbits%1$c%1$c%%macro INCLUDE 0%1$csection .rodata%1$c%2$cFTARGET db %3$cGrace_kid.s%3$c, 0%1$c%2$cOPNMODE db %3$cw%3$c, 0%1$c%2$cPAYLOAD db %3$c%4$s%3$c, 0%1$c%%endmacro%1$c%1$c%%macro LOGICAL 0%1$csection .text%1$cglobal main%1$cextern fopen%1$cextern fprintf%1$cextern fclose%1$c%1$cmain:%1$c%2$cpush rbp%1$c%2$cmov rbp, rsp%1$c%2$csub rsp, 16%1$c%1$c%2$clea rdi, [rel FTARGET]%1$c%2$clea rsi, [rel OPNMODE]%1$c%2$ccall fopen wrt ..plt%1$c%1$c%2$ctest rax, rax%1$c%2$cjz .fail%1$c%1$c%2$cmov [rbp - 8], rax%1$c%1$c%2$cmov rdi, rax%1$c%2$clea rsi, [rel PAYLOAD]%1$c%2$cmov rdx, 10%1$c%2$cmov rcx, 9%1$c%2$cmov r8,  34%1$c%2$clea r9,  [rel PAYLOAD]%1$c%2$cxor rax, rax%1$c%2$ccall fprintf wrt ..plt%1$c%1$c%2$cmov rdi, [rbp - 8]%1$c%2$ccall fclose wrt ..plt%1$c%1$c%2$cleave%1$c%2$cxor rax, rax%1$c%2$cret%1$c.fail:%1$c%2$cleave%1$c%2$cmov rax, 1%1$c%2$cret%1$c%%endmacro%1$c%1$c%%macro PROCESS 0%1$cINCLUDE%1$cLOGICAL%1$c%%endmacro%1$c%1$c; Comment%1$c%1$cPROCESS%1$c", 0
%endmacro

%macro LOGICAL 0
section .text
global main
extern fopen
extern fprintf
extern fclose

main:
	push rbp
	mov rbp, rsp
	sub rsp, 16

	lea rdi, [rel FTARGET]
	lea rsi, [rel OPNMODE]
	call fopen wrt ..plt

	test rax, rax
	jz .fail

	mov [rbp - 8], rax

	mov rdi, rax
	lea rsi, [rel PAYLOAD]
	mov rdx, 10
	mov rcx, 9
	mov r8,  34
	lea r9,  [rel PAYLOAD]
	xor rax, rax
	call fprintf wrt ..plt

	mov rdi, [rbp - 8]
	call fclose wrt ..plt

	leave
	xor rax, rax
	ret
.fail:
	leave
	mov rax, 1
	ret
%endmacro

%macro PROCESS 0
INCLUDE
LOGICAL
%endmacro

; Comment

PROCESS
