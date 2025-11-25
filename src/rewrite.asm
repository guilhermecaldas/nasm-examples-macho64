        global _main

        section .text
_main:
        mov rsi, msg
        call print

        mov rbx, 4
        add rbx, '0'
        mov [rel msg], rbx
        call print

        jmp exit
exit:
        mov rax, 0x2000001
        mov rdi, 0
        syscall

print:
        mov rax, 0x2000004
        mov rdi, 1
        mov rdx, 3
        syscall
        ret

        section .data
msg:
        db 'ue'
