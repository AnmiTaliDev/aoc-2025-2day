; SPDX-FileCopyrightText: AnmiTaliDev <anmitalidev@nuros.org>
; SPDX-License-Identifier: BSD-2-Clause

section .data
    newline db 10

section .bss
    input_buf resb 1048576

section .text

extern solve
global _start

_start:
    mov rax, 0
    mov rdi, 0
    mov rsi, input_buf
    mov rdx, 1048576
    syscall

    mov rbx, rax

    mov rdi, input_buf
    mov rsi, rbx
    call solve

    mov rdi, rax
    call print_uint

    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall

    mov rax, 60
    xor rdi, rdi
    syscall

print_uint:
    push rbp
    mov rbp, rsp
    sub rsp, 32

    lea rcx, [rbp - 1]
    mov rax, rdi
    xor r8, r8

    test rax, rax
    jnz .convert
    mov byte [rcx], '0'
    dec rcx
    inc r8
    jmp .print

.convert:
    test rax, rax
    jz .print
    xor rdx, rdx
    mov r9, 10
    div r9
    add dl, '0'
    mov [rcx], dl
    dec rcx
    inc r8
    jmp .convert

.print:
    inc rcx
    mov rax, 1
    mov rdi, 1
    mov rsi, rcx
    mov rdx, r8
    syscall

    add rsp, 32
    pop rbp
    ret
