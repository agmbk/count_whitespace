count_whitespace::count_whitespaces_avx2:
 push    rsi
 mov     r8d, edx
 and     r8d, 31
 mov     r10, rdx
 and     r10, -32
 cmp     rdx, 32
 jae     .LBB1_11
 xor     eax, eax
 jmp     .LBB1_2
.LBB1_11:
 xor     r9d, r9d
 vpbroadcastb ymm0, byte, ptr, [rip, +, .LCPI1_3]
 xor     eax, eax
.LBB1_12:
 vpcmpeqb ymm1, ymm0, ymmword, ptr, [rcx, +, r9]
 vpmovmskb r11d, ymm1
 mov     esi, r11d
 shr     esi
 and     esi, 1431655765
 sub     r11d, esi
 mov     esi, r11d
 and     esi, 858993459
 shr     r11d, 2
 and     r11d, 858993459
 add     r11d, esi
 mov     esi, r11d
 shr     esi, 4
 add     esi, r11d
 and     esi, 252645135
 imul    r11d, esi, 16843009
 shr     r11d, 24
 add     rax, r11
 add     r9, 32
 cmp     r10, r9
 jne     .LBB1_12
.LBB1_2:
 test    r8, r8
 je      .LBB1_10
 lea     r9, [rcx, +, r10]
 cmp     r8d, 8
 jae     .LBB1_5
 mov     r11, r9
 jmp     .LBB1_8
.LBB1_5:
 and     edx, 24
 lea     r11, [r9, +, rdx]
 vmovq   xmm0, rax
 lea     rax, [r10, +, rcx]
 add     rax, 4
 vpxor   xmm1, xmm1, xmm1
 xor     ecx, ecx
 vmovdqa xmm2, xmmword, ptr, [rip, +, __xmm@00000000000000000000000020202020]
 vpbroadcastq ymm3, qword, ptr, [rip, +, __real@0000000000000001]
.LBB1_6:
 vmovd   xmm4, dword, ptr, [rax, +, rcx, -, 4]
 vmovd   xmm5, dword, ptr, [rax, +, rcx]
 vpcmpeqb xmm4, xmm4, xmm2
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm3
 vpaddq  ymm0, ymm0, ymm4
 vpcmpeqb xmm4, xmm5, xmm2
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm3
 vpaddq  ymm1, ymm1, ymm4
 add     rcx, 8
 cmp     rdx, rcx
 jne     .LBB1_6
 vpaddq  ymm0, ymm1, ymm0
 vextracti128 xmm1, ymm0, 1
 vpaddq  xmm0, xmm0, xmm1
 vpshufd xmm1, xmm0, 238
 vpaddq  xmm0, xmm0, xmm1
 vmovq   rax, xmm0
 cmp     r8d, edx
 je      .LBB1_10
.LBB1_8:
 add     r9, r8
.LBB1_9:
 xor     ecx, ecx
 cmp     byte, ptr, [r11], 32
 lea     r11, [r11, +, 1]
 sete    cl
 add     rax, rcx
 cmp     r11, r9
 jne     .LBB1_9
.LBB1_10:
 pop     rsi
 vzeroupper
 ret