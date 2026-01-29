count_whitespace::count_whitespaces_avx2:
 push    rsi
 push    rdi
 push    rbx
 mov     r8d, edx
 and     r8d, 31
 cmp     rdx, 32
 jae     .LBB1_2
 xor     eax, eax
 jmp     .LBB1_7
.LBB1_2:
 lea     rax, [rdx, -, 32]
 mov     r11, rax
 shr     r11, 5
 inc     r11
 mov     r9d, r11d
 and     r9d, 7
 cmp     rax, 224
 jae     .LBB1_16
 xor     eax, eax
 mov     r10, rcx
 jmp     .LBB1_4
.LBB1_16:
 vpbroadcastb ymm0, byte, ptr, [rip, +, .LCPI1_3]
 and     r11, -8
 xor     eax, eax
 mov     r10, rcx
.LBB1_17:
 vpcmpeqb ymm1, ymm0, ymmword, ptr, [r10]
 vpcmpeqb ymm2, ymm0, ymmword, ptr, [r10, +, 32]
 vpcmpeqb ymm3, ymm0, ymmword, ptr, [r10, +, 64]
 vpmovmskb esi, ymm1
 vpmovmskb edi, ymm3
 vpcmpeqb ymm3, ymm0, ymmword, ptr, [r10, +, 128]
 popcnt  esi, esi
 popcnt  edi, edi
 add     rsi, rax
 vpmovmskb eax, ymm2
 vpcmpeqb ymm2, ymm0, ymmword, ptr, [r10, +, 96]
 popcnt  eax, eax
 add     rdi, rax
 add     rdi, rsi
 vpmovmskb esi, ymm3
 vpcmpeqb ymm3, ymm0, ymmword, ptr, [r10, +, 192]
 popcnt  esi, esi
 vpmovmskb eax, ymm2
 vpcmpeqb ymm2, ymm0, ymmword, ptr, [r10, +, 160]
 popcnt  eax, eax
 add     rsi, rax
 vpmovmskb eax, ymm2
 vpcmpeqb ymm2, ymm0, ymmword, ptr, [r10, +, 224]
 add     r10, 256
 popcnt  ebx, eax
 vpmovmskb eax, ymm3
 add     rbx, rsi
 popcnt  esi, eax
 add     rbx, rdi
 vpmovmskb eax, ymm2
 popcnt  eax, eax
 add     rax, rsi
 add     rax, rbx
 add     r11, -8
 jne     .LBB1_17
.LBB1_4:
 test    r9, r9
 je      .LBB1_7
 vpbroadcastb ymm0, byte, ptr, [rip, +, .LCPI1_3]
 shl     r9d, 5
 xor     r11d, r11d
.LBB1_6:
 vpcmpeqb ymm1, ymm0, ymmword, ptr, [r10, +, r11]
 add     r11, 32
 vpmovmskb esi, ymm1
 popcnt  esi, esi
 add     rax, rsi
 cmp     r9, r11
 jne     .LBB1_6
.LBB1_7:
 test    r8, r8
 je      .LBB1_15
 mov     r11, rdx
 and     r11, -32
 lea     r9, [rcx, +, r11]
 cmp     r8d, 8
 jae     .LBB1_10
 mov     r10, r9
 jmp     .LBB1_13
.LBB1_10:
 vpbroadcastb xmm2, byte, ptr, [rip, +, .LCPI1_3]
 vpbroadcastq ymm3, qword, ptr, [rip, +, __real@0000000000000001]
 and     edx, 24
 vmovq   xmm0, rax
 lea     rax, [r11, +, rcx, +, 4]
 vpxor   xmm1, xmm1, xmm1
 xor     ecx, ecx
 lea     r10, [r9, +, rdx]
.LBB1_11:
 vmovd   xmm4, dword, ptr, [rax, +, rcx, -, 4]
 vmovd   xmm5, dword, ptr, [rax, +, rcx]
 add     rcx, 8
 vpcmpeqb xmm4, xmm4, xmm2
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm3
 vpaddq  ymm0, ymm0, ymm4
 vpcmpeqb xmm4, xmm5, xmm2
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm3
 vpaddq  ymm1, ymm1, ymm4
 cmp     rdx, rcx
 jne     .LBB1_11
 vpaddq  ymm0, ymm1, ymm0
 vextracti128 xmm1, ymm0, 1
 vpaddq  xmm0, xmm0, xmm1
 vpshufd xmm1, xmm0, 238
 vpaddq  xmm0, xmm0, xmm1
 vmovq   rax, xmm0
 cmp     r8d, edx
 je      .LBB1_15
.LBB1_13:
 add     r9, r8
.LBB1_14:
 xor     ecx, ecx
 cmp     byte, ptr, [r10], 32
 lea     r10, [r10, +, 1]
 sete    cl
 add     rax, rcx
 cmp     r10, r9
 jne     .LBB1_14
.LBB1_15:
 pop     rbx
 pop     rdi
 pop     rsi
 vzeroupper
 ret