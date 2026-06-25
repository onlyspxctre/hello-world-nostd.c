.intel_syntax noprefix

.global write
.global exit
.global strlen

write:
    mov rax, 1
    syscall

exit:
    mov rax, 60
    syscall

strlen:
    xor rax, rax

strlen__loop:
    cmp byte ptr [rdi], 0
    je strlen__done
    inc rax
    inc rdi
    jmp strlen__loop

strlen__done:
    ret
