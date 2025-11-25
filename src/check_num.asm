        global _main
        default rel

        section .text
exit:
        mov rax, 0x2000001
        xor rdi, rdi
        syscall

write:
        mov rax, syscall_write         ; write
        mov rdi, stdout                ; stdout
        syscall
        ret

read:
        mov rax, syscall_read          ; read
        mov rdi, stdin                 ; stdin
        syscall
        ret

print_lower:
        mov rsi, msg_lower
        mov rdx, msg_lower.len
        call write
        jmp exit

print_greater:
        mov rsi, msg_greater
        mov rdx, msg_greater.len
        call write
        jmp exit

print_equals:
        mov rsi, msg_equals
        mov rdx, msg_equals.len
        call write
        jmp exit

print_wrong:
        mov rsi, msg_wrong
        mov rdx, msg_wrong.len
        call write
        jmp _main

_main:
; print message asking for a number
        mov rsi, msg_choose
        mov rdx, msg_choose.len
        call write

; read user number
        mov rax, syscall_read          ; read
        mov rdi, stdin                 ; stdin
        mov rsi, num
        mov rdx, 0xff
        syscall
; call read
        mov rcx, [num]

; check if number is lower than 1
        cmp rcx, '1'
        jl print_wrong

; check if number is greater than 10
        cmp rcx, '10'
        jg print_wrong

; check if number is lower, greater of equals to 5
        cmp rcx, '5'
        jl print_lower
        jg print_greater
        je print_equals

        section .data

        syscall_write equ 0x2000004
        syscall_read equ 0x2000003
        syscall_exit equ 0x2000001
        stdout equ 1
        stdin equ 0
msg_choose:
        db "Choose a number between 1 and 10", 0x0A
        .len equ $-msg_choose
msg_wrong:
        db "Your number is out of bounds!", 0x0A
        .len equ $-msg_wrong
msg_lower:
        db "Your number is lower than 5", 0x0A
        .len equ $-msg_lower
msg_greater:
        db "Your number is greater than 5", 0x0A
        .len equ $-msg_greater
msg_equals:
        db "Your number is 5", 0x0A
        .len equ $-msg_equals

        section .bss
num:
        resb 0xff
