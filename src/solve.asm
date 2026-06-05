; SPDX-FileCopyrightText: AnmiTaliDev <anmitalidev@nuros.org>
; SPDX-License-Identifier: BSD-2-Clause

section .data
    pow10 dq 1, 10, 100, 1000, 10000, 100000, 1000000, 10000000, 100000000, 1000000000

section .bss
    range_lo resq 1000
    range_hi resq 1000

section .text

global solve

; parse_uint: reads decimal digits at [r12+rbx], advances rbx, returns value in rax
parse_uint:
    xor rax, rax
.loop:
    cmp rbx, r13
    jge .done
    movzx rcx, byte [r12 + rbx]
    cmp cl, '0'
    jl .done
    cmp cl, '9'
    jg .done
    imul rax, rax, 10
    sub cl, '0'
    add rax, rcx
    inc rbx
    jmp .loop
.done:
    ret

; solve(rdi=buf, rsi=len) -> rax = sum of all invalid IDs in ranges
;
; An invalid ID is a number equal to base*(10^k+1) for some k-digit base.
; For each range [lo,hi] and each k, the arithmetic series formula gives
; the sum of all matching doubled numbers without per-number iteration.
solve:
    push rbx
    push r12
    push r13
    push r14
    push r15
    push rbp

    mov r12, rdi
    mov r13, rsi
    xor rbx, rbx
    xor r14, r14

.parse_loop:
    cmp rbx, r13
    jge .parse_done
    movzx rax, byte [r12 + rbx]
    cmp al, '0'
    jl .skip_char
    cmp al, '9'
    jg .skip_char
    call parse_uint
    mov [range_lo + r14*8], rax
    inc rbx
    call parse_uint
    mov [range_hi + r14*8], rax
    inc r14
    jmp .parse_loop

.skip_char:
    inc rbx
    jmp .parse_loop

.parse_done:
    xor r15, r15
    mov rbp, 1

.k_loop:
    cmp rbp, 9
    jg .k_done

    mov rax, [pow10 + rbp*8]
    inc rax
    mov r9, rax

    lea rax, [rbp - 1]
    mov r10, [pow10 + rax*8]

    mov rax, [pow10 + rbp*8]
    dec rax
    mov r11, rax

    xor rbx, rbx

.range_loop:
    cmp rbx, r14
    jge .range_done

    mov rsi, [range_lo + rbx*8]
    mov rdi, [range_hi + rbx*8]

    mov rax, rsi
    add rax, r9
    dec rax
    xor rdx, rdx
    div r9
    mov rcx, rax
    cmp rcx, r10
    jge .a_ok
    mov rcx, r10
.a_ok:

    mov rax, rdi
    xor rdx, rdx
    div r9
    cmp rax, r11
    jle .b_ok
    mov rax, r11
.b_ok:

    cmp rax, rcx
    jl .next_range

    mov rdx, rax
    sub rdx, rcx
    inc rdx

    mov r8, rcx
    add r8, rax

    mov rax, rdx
    test rax, 1
    jz .count_even
    shr r8, 1
    mul r8
    jmp .sum_done
.count_even:
    shr rax, 1
    mul r8
.sum_done:
    mul r9
    add r15, rax

.next_range:
    inc rbx
    jmp .range_loop

.range_done:
    inc rbp
    jmp .k_loop

.k_done:
    mov rax, r15

    pop rbp
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
