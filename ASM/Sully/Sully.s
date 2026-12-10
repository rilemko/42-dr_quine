bits 64
section .note.GNU-stack noalloc noexec nowrite progbits

section .rodata
	PAYLOAD db "bits 64%1$csection .note.GNU-stack noalloc noexec nowrite progbits%1$c%1$csection .rodata%1$c%2$cPAYLOAD db %3$c%4$s%3$c, 0%1$c%2$cOPNMODE db %3$cw%3$c, 0%1$c%2$cFFORMAT db %3$cSully_%%d.s%3$c, 0%1$c%2$cEFORMAT db %3$cnasm -f elf64 -d FLAG Sully_%%1$d.s -o tmp.o && gcc tmp.o -o Sully_%%1$d && rm tmp.o && ./Sully_%%1$d%3$c, 0%1$c%1$csection .bss%1$c%2$ctmp resb 1024%1$c%1$csection .text%1$cglobal main%1$cextern sprintf%1$cextern fprintf%1$cextern fopen%1$cextern fclose%1$cextern system%1$cmain:%1$c%2$cpush rbp%1$c%2$cmov rbp, rsp%1$c%2$cpush r12%1$c%2$cpush r13%1$c%1$c%2$cmov r12, %5$d%1$c%2$c%%ifdef FLAG%1$c%2$cdec r12%1$c%2$c%%endif%1$c%2$ccmp r12, 0%1$c%2$cjl .done%1$c%1$c%2$clea rdi, [rel tmp]%1$c%2$clea rsi, [rel FFORMAT]%1$c%2$cmov rdx, r12%1$c%2$cxor rax, rax%1$c%2$ccall sprintf wrt ..plt%1$c%1$c%2$clea rdi, [rel tmp]%1$c%2$clea rsi, [rel OPNMODE]%1$c%2$ccall fopen wrt ..plt%1$c%1$c%2$ctest rax, rax%1$c%2$cjz .fail%1$c%1$c%2$cmov r13, rax%1$c%1$c%2$cmov rdi, r13%1$c%2$clea rsi, [rel PAYLOAD]%1$c%2$cmov rdx, 10%1$c%2$cmov rcx, 9%1$c%2$cmov r8,  34%1$c%2$clea r9, [rel PAYLOAD]%1$c%2$csub rsp, 8%1$c%2$cpush r12%1$c%2$cxor rax, rax%1$c%2$ccall fprintf wrt ..plt%1$c%2$cadd rsp, 16%1$c%1$c%2$cmov rdi, r13%1$c%2$ccall fclose wrt ..plt%1$c%1$c%2$clea rdi, [rel tmp]%1$c%2$clea rsi, [rel EFORMAT]%1$c%2$cmov rdx, r12%1$c%2$cxor rax, rax%1$c%2$ccall sprintf wrt ..plt%1$c%1$c%2$clea rdi, [rel tmp]%1$c%2$ccall system wrt ..plt%1$c.done:%1$c%2$cpop r13%1$c%2$cpop r12%1$c%2$cleave%1$c%2$cxor rax, rax%1$c%2$cret%1$c.fail:%1$c%2$cpop r13%1$c%2$cpop r12%1$c%2$cleave%1$c%2$cmov rax, 1%1$c%2$cret%1$c", 0
	OPNMODE db "w", 0
	FFORMAT db "Sully_%d.s", 0
	EFORMAT db "nasm -f elf64 -d FLAG Sully_%1$d.s -o tmp.o && gcc tmp.o -o Sully_%1$d && rm tmp.o && ./Sully_%1$d", 0

section .bss
	tmp resb 1024

section .text
global main
extern sprintf
extern fprintf
extern fopen
extern fclose
extern system
main:
	push rbp
	mov rbp, rsp
	push r12
	push r13

	mov r12, 5
	%ifdef FLAG
	dec r12
	%endif
	cmp r12, 0
	jl .done

	lea rdi, [rel tmp]
	lea rsi, [rel FFORMAT]
	mov rdx, r12
	xor rax, rax
	call sprintf wrt ..plt

	lea rdi, [rel tmp]
	lea rsi, [rel OPNMODE]
	call fopen wrt ..plt

	test rax, rax
	jz .fail

	mov r13, rax

	mov rdi, r13
	lea rsi, [rel PAYLOAD]
	mov rdx, 10
	mov rcx, 9
	mov r8,  34
	lea r9, [rel PAYLOAD]
	sub rsp, 8
	push r12
	xor rax, rax
	call fprintf wrt ..plt
	add rsp, 16

	mov rdi, r13
	call fclose wrt ..plt

	lea rdi, [rel tmp]
	lea rsi, [rel EFORMAT]
	mov rdx, r12
	xor rax, rax
	call sprintf wrt ..plt

	lea rdi, [rel tmp]
	call system wrt ..plt
.done:
	pop r13
	pop r12
	leave
	xor rax, rax
	ret
.fail:
	pop r13
	pop r12
	leave
	mov rax, 1
	ret
