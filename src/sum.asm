        global _main                   ; must be declared for using gcc
        default rel

        segment	.text
_main:                                 ; tell linker entry point
        mov rax, sys_write
        mov rdi, stdout
        mov rsi, msg1
        mov rdx, len1
        syscall

        mov rax, sys_read
        mov rdi, stdin
        mov rsi, num1
        mov rdx, 2
        syscall

        mov rax, sys_write
        mov rdi, stdout
        mov rsi, msg2
        mov rdx, len2
        syscall

        mov rax, sys_read
        mov rdi, stdin
        mov rsi, num2
        mov rdx, 2
        syscall

        mov rax, sys_write
        mov rdi, stdout
        mov rsi, msg3
        mov rdx, len3
        syscall

; moving the first number to rax register and second number to rdi
; and subtracting ascii '0' to convert it into a decimal number
        mov rax, [num1]
        sub rax, '0'

        mov rdi, [num2]
        sub rdi, '0'

; add rax and rdi
        add rax, rdi
; add '0' to to convert the sum from decimal to ASCII
        add rax, '0'

; storing the sum in memory location res
        mov [res], rax

; print the sum
        mov rax, sys_write
        mov rdi, stdout
        mov rsi, res
        mov rdx, 1
        syscall

exit:
        mov rax, sys_exit
        xor rdi, rdi
        syscall

        segment .data
msg1:
        db "Enter a digit ", 0xA, 0xD
        len1 equ $- msg1

msg2:
        db "Please enter a second digit", 0xA, 0xD
        len2 equ $- msg2

msg3:
        db "The sum is: "
        len3 equ $- msg3

        segment .bss
        sys_exit equ 0x2000001
        sys_read equ 0x2000003
        sys_write equ 0x2000004
        stdin equ 0
        stdout equ 1

        num1 resb 2
        num2 resb 2
        res resb 1
