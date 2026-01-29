count_whitespace::count_whitespaces_bytes:
 sub     rsp, 72
 vmovdqa xmmword, ptr, [rsp, +, 48], xmm9
 vmovdqa xmmword, ptr, [rsp, +, 32], xmm8
 vmovdqa xmmword, ptr, [rsp, +, 16], xmm7
 vmovdqa xmmword, ptr, [rsp], xmm6
 test    rdx, rdx
 je      .LBB2_1
 cmp     rdx, 4
 jae     .LBB2_4
 xor     eax, eax
 mov     r9, rcx
 jmp     .LBB2_14
.LBB2_1:
 xor     eax, eax
 jmp     .LBB2_16
.LBB2_4:
 cmp     rdx, 16
 jae     .LBB2_9
 xor     r8d, r8d
 xor     eax, eax
 jmp     .LBB2_6
.LBB2_9:
 vpbroadcastb xmm1, byte, ptr, [rip, +, .LCPI2_2]
 vpbroadcastq ymm2, qword, ptr, [rip, +, __real@0000000000000001]
 mov     r8, rdx
 and     r8, -16
 vpxor   xmm0, xmm0, xmm0
 xor     eax, eax
 vpxor   xmm3, xmm3, xmm3
 vpxor   xmm4, xmm4, xmm4
 vpxor   xmm5, xmm5, xmm5
.LBB2_10:
 vmovd   xmm6, dword, ptr, [rcx, +, rax]
 vmovd   xmm7, dword, ptr, [rcx, +, rax, +, 4]
 vmovd   xmm8, dword, ptr, [rcx, +, rax, +, 8]
 vmovd   xmm9, dword, ptr, [rcx, +, rax, +, 12]
 add     rax, 16
 vpcmpeqb xmm6, xmm6, xmm1
 vpmovzxbq ymm6, xmm6
 vpand   ymm6, ymm6, ymm2
 vpaddq  ymm0, ymm0, ymm6
 vpcmpeqb xmm6, xmm7, xmm1
 vpmovzxbq ymm6, xmm6
 vpand   ymm6, ymm6, ymm2
 vpaddq  ymm3, ymm3, ymm6
 vpcmpeqb xmm6, xmm8, xmm1
 vpmovzxbq ymm6, xmm6
 vpand   ymm6, ymm6, ymm2
 vpaddq  ymm4, ymm4, ymm6
 vpcmpeqb xmm6, xmm9, xmm1
 vpmovzxbq ymm6, xmm6
 vpand   ymm6, ymm6, ymm2
 vpaddq  ymm5, ymm5, ymm6
 cmp     r8, rax
 jne     .LBB2_10
 vpaddq  ymm0, ymm3, ymm0
 vpaddq  ymm0, ymm4, ymm0
 vpaddq  ymm0, ymm5, ymm0
 vextracti128 xmm1, ymm0, 1
 vpaddq  xmm0, xmm0, xmm1
 vpshufd xmm1, xmm0, 238
 vpaddq  xmm0, xmm0, xmm1
 vmovq   rax, xmm0
 cmp     rdx, r8
 je      .LBB2_16
 test    dl, 12
 je      .LBB2_13
.LBB2_6:
 vpbroadcastb xmm1, byte, ptr, [rip, +, .LCPI2_2]
 vpbroadcastq ymm2, qword, ptr, [rip, +, __real@0000000000000001]
 mov     r10, rdx
 and     r10, -4
 vmovq   xmm0, rax
 lea     r9, [rcx, +, r10]
.LBB2_7:
 vmovd   xmm3, dword, ptr, [rcx, +, r8]
 add     r8, 4
 vpcmpeqb xmm3, xmm3, xmm1
 vpmovzxbq ymm3, xmm3
 vpand   ymm3, ymm3, ymm2
 vpaddq  ymm0, ymm0, ymm3
 cmp     r10, r8
 jne     .LBB2_7
 vextracti128 xmm1, ymm0, 1
 vpaddq  xmm0, xmm0, xmm1
 vpshufd xmm1, xmm0, 238
 vpaddq  xmm0, xmm0, xmm1
 vmovq   rax, xmm0
 cmp     rdx, r10
 jne     .LBB2_14
 jmp     .LBB2_16
.LBB2_13:
 add     r8, rcx
 mov     r9, r8
.LBB2_14:
 add     rcx, rdx
.LBB2_15:
 xor     edx, edx
 cmp     byte, ptr, [r9], 32
 lea     r9, [r9, +, 1]
 sete    dl
 add     rax, rdx
 cmp     r9, rcx
 jne     .LBB2_15
.LBB2_16:
 vmovaps xmm6, xmmword, ptr, [rsp]
 vmovaps xmm7, xmmword, ptr, [rsp, +, 16]
 vmovaps xmm8, xmmword, ptr, [rsp, +, 32]
 vmovaps xmm9, xmmword, ptr, [rsp, +, 48]
 add     rsp, 72
 vzeroupper
 ret