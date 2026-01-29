count_whitespace::count_whitespaces_std:
 push    rsi
 test    rdx, rdx
 je      .LBB0_1
 add     rdx, rcx
 xor     eax, eax
 jmp     .LBB0_3
.LBB0_4:
 inc     rcx
.LBB0_11:
 xor     r9d, r9d
 cmp     r8d, 32
 sete    r9b
 add     rax, r9
 cmp     rcx, rdx
 je      .LBB0_12
.LBB0_3:
 movzx   r11d, byte, ptr, [rcx]
 movzx   r8d, r11b
 test    r8b, r8b
 jns     .LBB0_4
 mov     r9d, r8d
 and     r9d, 31
 movzx   esi, byte, ptr, [rcx, +, 1]
 and     esi, 63
 cmp     r8b, -33
 jbe     .LBB0_6
 movzx   r10d, byte, ptr, [rcx, +, 2]
 shl     esi, 6
 and     r10d, 63
 or      r10d, esi
 cmp     r11b, -16
 jb      .LBB0_8
 movzx   r8d, byte, ptr, [rcx, +, 3]
 and     r9d, 7
 shl     r9d, 18
 shl     r10d, 6
 and     r8d, 63
 or      r8d, r10d
 or      r8d, r9d
 cmp     r8d, 1114112
 je      .LBB0_12
 add     rcx, 4
 jmp     .LBB0_11
.LBB0_6:
 add     rcx, 2
 shl     r9d, 6
 or      r9d, esi
 mov     r8d, r9d
 jmp     .LBB0_11
.LBB0_8:
 add     rcx, 3
 shl     r9d, 12
 or      r10d, r9d
 mov     r8d, r10d
 jmp     .LBB0_11
.LBB0_12:
 pop     rsi
 ret
.LBB0_1:
 xor     eax, eax
 pop     rsi
 ret