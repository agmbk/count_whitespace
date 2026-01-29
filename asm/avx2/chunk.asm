count_whitespace::count_whitespaces_chunk:
 push    r14
 push    rsi
 push    rdi
 push    rbp
 push    rbx
 sub     rsp, 144
 vmovdqa xmmword, ptr, [rsp, +, 128], xmm14
 vmovdqa xmmword, ptr, [rsp, +, 112], xmm13
 vmovdqa xmmword, ptr, [rsp, +, 96], xmm12
 vmovdqa xmmword, ptr, [rsp, +, 80], xmm11
 vmovdqa xmmword, ptr, [rsp, +, 64], xmm10
 vmovdqa xmmword, ptr, [rsp, +, 48], xmm9
 vmovdqa xmmword, ptr, [rsp, +, 32], xmm8
 vmovdqa xmmword, ptr, [rsp, +, 16], xmm7
 vmovdqa xmmword, ptr, [rsp], xmm6
 mov     r10, rdx
 and     r10, -32
 mov     r9d, edx
 and     r9d, 31
 lea     r8, [rcx, +, r10]
 test    r10, r10
 je      .LBB3_1
 lea     r11, [rcx, +, 32]                                                                                                                
 lea     rax, [rdx, -, 32]
 cmp     rax, 96
 jae     .LBB3_4
 xor     eax, eax                                                                                                                         
 mov     r14, rcx
 jmp     .LBB3_14
.LBB3_1:                                                                                                                                  
 xor     eax, eax                                                                                                                         
 jmp     .LBB3_16
.LBB3_4:                                                                                                                                  
 mov     rsi, rax                                                                                                                         
 shr     rsi, 5
 movabs  rdi, 1152921504606846960
 inc     rsi
 cmp     rax, 480
 jae     .LBB3_9
 xor     ebx, ebx                                                                                                                         
 xor     eax, eax
 jmp     .LBB3_6
.LBB3_9:                                                                                                                                  
 vpbroadcastb xmm0, byte, ptr, [rip, +, .LCPI3_3]                                                                                         
 vpbroadcastq ymm1, qword, ptr, [rip, +, __real@0000000000000001]
 mov     rbx, rsi
 and     rbx, rdi
 vpxor   xmm5, xmm5, xmm5
 xor     eax, eax
 vpxor   xmm3, xmm3, xmm3
 vpxor   xmm7, xmm7, xmm7
 vpxor   xmm6, xmm6, xmm6
.LBB3_10:
 mov     r14, rax                                                                                                                         
 shl     r14, 5
 add     rax, 16
 movzx   ebp, byte, ptr, [rcx, +, r14]
 vmovd   xmm2, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 128]
 vpinsrb xmm2, xmm2, byte, ptr, [rcx, +, r14, +, 32], 1
 vpinsrb xmm2, xmm2, byte, ptr, [rcx, +, r14, +, 64], 2
 vmovd   xmm4, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 256]
 vpinsrb xmm4, xmm4, byte, ptr, [rcx, +, r14, +, 160], 1
 vpinsrb xmm2, xmm2, byte, ptr, [rcx, +, r14, +, 96], 3
 vpinsrb xmm4, xmm4, byte, ptr, [rcx, +, r14, +, 192], 2
 vmovd   xmm8, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 384]
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 288], 1
 vpinsrb xmm4, xmm4, byte, ptr, [rcx, +, r14, +, 224], 3
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 320], 2
 vmovd   xmm9, ebp
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 416], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 1]
 vpcmpeqb xmm2, xmm2, xmm0
 vpmovzxbq ymm2, xmm2
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 352], 3
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 448], 2
 vpand   ymm2, ymm2, ymm1
 vpcmpeqb xmm4, xmm4, xmm0
 vpmovzxbq ymm4, xmm4
 vpaddq  ymm2, ymm5, ymm2
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 480], 3
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vpcmpeqb xmm4, xmm8, xmm0
 vpmovzxbq ymm4, xmm4
 vpcmpeqb xmm5, xmm9, xmm0
 vpmovzxbq ymm5, xmm5
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm4, ymm7, ymm4
 vpand   ymm5, ymm5, ymm1
 vpaddq  ymm5, ymm6, ymm5
 vmovd   xmm6, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 129]
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 33], 1
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 65], 2
 vmovd   xmm7, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 257]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 161], 1
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 97], 3
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 193], 2
 vmovd   xmm8, ebp
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 289], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 385]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 225], 3
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 321], 2
 vpcmpeqb xmm6, xmm6, xmm0
 vpmovzxbq ymm6, xmm6
 vpinsrb xmm9, xmm8, byte, ptr, [rcx, +, r14, +, 353], 3
 vmovd   xmm8, ebp
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 417], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 2]
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 449], 2
 vpinsrb xmm10, xmm8, byte, ptr, [rcx, +, r14, +, 481], 3
 vpand   ymm8, ymm6, ymm1
 vpcmpeqb xmm6, xmm7, xmm0
 vpcmpeqb xmm7, xmm9, xmm0
 vpmovzxbq ymm6, xmm6
 vpmovzxbq ymm7, xmm7
 vpand   ymm9, ymm6, ymm1
 vpand   ymm7, ymm7, ymm1
 vpcmpeqb xmm6, xmm10, xmm0
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 34], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 130]
 vpmovzxbq ymm6, xmm6
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 66], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 162], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 258]
 vpand   ymm6, ymm6, ymm1
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 98], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 194], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 290], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 386]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 226], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 322], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 418], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 3]
 vpcmpeqb xmm10, xmm10, xmm0
 vpmovzxbq ymm10, xmm10
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 354], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 450], 2
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm8, ymm8, ymm10
 vpaddq  ymm2, ymm8, ymm2
 vpcmpeqb xmm8, xmm11, xmm0
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 482], 3
 vpmovzxbq ymm8, xmm8
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm8, ymm9, ymm8
 vpaddq  ymm3, ymm8, ymm3
 vpcmpeqb xmm8, xmm12, xmm0
 vpmovzxbq ymm8, xmm8
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm7, ymm8, ymm7
 vpaddq  ymm4, ymm4, ymm7
 vpcmpeqb xmm7, xmm13, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm6, ymm6, ymm7
 vpaddq  ymm5, ymm5, ymm6
 vmovd   xmm6, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 131]
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 35], 1
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 67], 2
 vmovd   xmm7, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 259]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 163], 1
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 99], 3
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 195], 2
 vmovd   xmm8, ebp
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 291], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 387]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 227], 3
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 323], 2
 vpcmpeqb xmm6, xmm6, xmm0
 vpmovzxbq ymm6, xmm6
 vpinsrb xmm9, xmm8, byte, ptr, [rcx, +, r14, +, 355], 3
 vmovd   xmm8, ebp
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 419], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 4]
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 451], 2
 vpinsrb xmm10, xmm8, byte, ptr, [rcx, +, r14, +, 483], 3
 vpand   ymm8, ymm6, ymm1
 vpcmpeqb xmm6, xmm7, xmm0
 vpmovzxbq ymm6, xmm6
 vpand   ymm7, ymm6, ymm1
 vpcmpeqb xmm6, xmm9, xmm0
 vpmovzxbq ymm6, xmm6
 vpcmpeqb xmm9, xmm10, xmm0
 vpmovzxbq ymm9, xmm9
 vpand   ymm10, ymm6, ymm1
 vpand   ymm6, ymm9, ymm1
 vmovd   xmm9, ebp
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 36], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 132]
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 68], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 164], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 260]
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 100], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 196], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 292], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 388]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 228], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 324], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 420], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 5]
 vpcmpeqb xmm9, xmm9, xmm0
 vpmovzxbq ymm9, xmm9
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 356], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 452], 2
 vpand   ymm9, ymm9, ymm1
 vpaddq  ymm9, ymm8, ymm9
 vpcmpeqb xmm8, xmm11, xmm0
 vpmovzxbq ymm8, xmm8
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 484], 3
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm8, ymm8, ymm7
 vpcmpeqb xmm7, xmm12, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm7, ymm10, ymm7
 vpcmpeqb xmm10, xmm13, xmm0
 vpmovzxbq ymm10, xmm10
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm6, ymm10, ymm6
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 37], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 133]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 69], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 165], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 261]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 101], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 197], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 293], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 389]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 229], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 325], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 421], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 6]
 vpcmpeqb xmm10, xmm10, xmm0
 vpmovzxbq ymm10, xmm10
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 357], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 453], 2
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm9, ymm9, ymm10
 vpaddq  ymm2, ymm9, ymm2
 vpcmpeqb xmm9, xmm11, xmm0
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 485], 3
 vpmovzxbq ymm9, xmm9
 vpand   ymm9, ymm9, ymm1
 vpaddq  ymm8, ymm8, ymm9
 vpaddq  ymm3, ymm8, ymm3
 vpcmpeqb xmm8, xmm12, xmm0
 vpmovzxbq ymm8, xmm8
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm7, ymm8, ymm7
 vpaddq  ymm4, ymm4, ymm7
 vpcmpeqb xmm7, xmm13, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm6, ymm6, ymm7
 vpaddq  ymm5, ymm5, ymm6
 vmovd   xmm6, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 134]
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 38], 1
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 70], 2
 vmovd   xmm7, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 262]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 166], 1
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 102], 3
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 198], 2
 vmovd   xmm8, ebp
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 294], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 390]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 230], 3
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 326], 2
 vpcmpeqb xmm6, xmm6, xmm0
 vpmovzxbq ymm6, xmm6
 vpinsrb xmm9, xmm8, byte, ptr, [rcx, +, r14, +, 358], 3
 vmovd   xmm8, ebp
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 422], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 7]
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 454], 2
 vpinsrb xmm10, xmm8, byte, ptr, [rcx, +, r14, +, 486], 3
 vpand   ymm8, ymm6, ymm1
 vpcmpeqb xmm6, xmm7, xmm0
 vpmovzxbq ymm6, xmm6
 vpand   ymm7, ymm6, ymm1
 vpcmpeqb xmm6, xmm9, xmm0
 vpmovzxbq ymm6, xmm6
 vpcmpeqb xmm9, xmm10, xmm0
 vpmovzxbq ymm10, xmm9
 vpand   ymm9, ymm6, ymm1
 vpand   ymm6, ymm10, ymm1
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 39], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 135]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 71], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 167], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 263]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 103], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 199], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 295], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 391]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 231], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 327], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 423], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 8]
 vpcmpeqb xmm10, xmm10, xmm0
 vpmovzxbq ymm10, xmm10
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 359], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 455], 2
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm8, ymm8, ymm10
 vpcmpeqb xmm10, xmm11, xmm0
 vpmovzxbq ymm10, xmm10
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 487], 3
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm7, ymm10, ymm7
 vpcmpeqb xmm10, xmm12, xmm0
 vpmovzxbq ymm10, xmm10
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm9, ymm9, ymm10
 vpcmpeqb xmm10, xmm13, xmm0
 vpmovzxbq ymm10, xmm10
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm6, ymm10, ymm6
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 40], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 136]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 72], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 168], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 264]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 104], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 200], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 296], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 392]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 232], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 328], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 424], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 9]
 vpcmpeqb xmm10, xmm10, xmm0
 vpmovzxbq ymm10, xmm10
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 360], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 456], 2
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm10, ymm8, ymm10
 vpcmpeqb xmm8, xmm11, xmm0
 vpmovzxbq ymm8, xmm8
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 488], 3
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm8, ymm8, ymm7
 vpcmpeqb xmm7, xmm12, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm7, ymm9, ymm7
 vpcmpeqb xmm9, xmm13, xmm0
 vpmovzxbq ymm9, xmm9
 vpand   ymm9, ymm9, ymm1
 vpaddq  ymm6, ymm9, ymm6
 vmovd   xmm9, ebp
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 41], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 137]
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 73], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 169], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 265]
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 105], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 201], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 297], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 393]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 233], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 329], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 425], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 10]
 vpcmpeqb xmm9, xmm9, xmm0
 vpmovzxbq ymm9, xmm9
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 361], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 457], 2
 vpand   ymm9, ymm9, ymm1
 vpaddq  ymm9, ymm10, ymm9
 vpaddq  ymm2, ymm9, ymm2
 vpcmpeqb xmm9, xmm11, xmm0
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 489], 3
 vpmovzxbq ymm9, xmm9
 vpand   ymm9, ymm9, ymm1
 vpaddq  ymm8, ymm8, ymm9
 vpaddq  ymm3, ymm8, ymm3
 vpcmpeqb xmm8, xmm12, xmm0
 vpmovzxbq ymm8, xmm8
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm7, ymm8, ymm7
 vpaddq  ymm4, ymm4, ymm7
 vpcmpeqb xmm7, xmm13, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm6, ymm6, ymm7
 vpaddq  ymm5, ymm5, ymm6
 vmovd   xmm6, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 138]
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 42], 1
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 74], 2
 vmovd   xmm7, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 266]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 170], 1
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 106], 3
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 202], 2
 vmovd   xmm8, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 394]
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 298], 1
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 234], 3
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 330], 2
 vmovd   xmm9, ebp
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 426], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 11]
 vpcmpeqb xmm6, xmm6, xmm0
 vpmovzxbq ymm6, xmm6
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 362], 3
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 458], 2
 vpcmpeqb xmm7, xmm7, xmm0
 vpand   ymm6, ymm6, ymm1
 vpmovzxbq ymm7, xmm7
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 490], 3
 vpand   ymm11, ymm7, ymm1
 vpcmpeqb xmm8, xmm8, xmm0
 vpmovzxbq ymm8, xmm8
 vpcmpeqb xmm7, xmm9, xmm0
 vmovd   xmm9, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 139]
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 43], 1
 vpand   ymm8, ymm8, ymm1
 vpmovzxbq ymm7, xmm7
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 75], 2
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 171], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 267]
 vpand   ymm7, ymm7, ymm1
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 107], 3
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 203], 2
 vpinsrb xmm12, xmm10, byte, ptr, [rcx, +, r14, +, 235], 3
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 299], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 395]
 vpcmpeqb xmm9, xmm9, xmm0
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 331], 2
 vpmovzxbq ymm9, xmm9
 vpinsrb xmm13, xmm10, byte, ptr, [rcx, +, r14, +, 363], 3
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 427], 1
 vpand   ymm9, ymm9, ymm1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 12]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 459], 2
 vpinsrb xmm14, xmm10, byte, ptr, [rcx, +, r14, +, 491], 3
 vpaddq  ymm10, ymm9, ymm6
 vpcmpeqb xmm9, xmm13, xmm0
 vpcmpeqb xmm6, xmm12, xmm0
 vpmovzxbq ymm9, xmm9
 vpmovzxbq ymm6, xmm6
 vpand   ymm9, ymm9, ymm1
 vpand   ymm6, ymm6, ymm1
 vpaddq  ymm8, ymm8, ymm9
 vpaddq  ymm6, ymm11, ymm6
 vpcmpeqb xmm9, xmm14, xmm0
 vpmovzxbq ymm9, xmm9
 vpand   ymm9, ymm9, ymm1
 vpaddq  ymm9, ymm9, ymm7
 vmovd   xmm7, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 140]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 44], 1
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 76], 2
 vmovd   xmm11, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 268]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 172], 1
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 108], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 204], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 300], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 396]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 236], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 332], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 428], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 13]
 vpcmpeqb xmm7, xmm7, xmm0
 vpmovzxbq ymm7, xmm7
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 364], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 460], 2
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm7, ymm10, ymm7
 vpcmpeqb xmm10, xmm11, xmm0
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 492], 3
 vpmovzxbq ymm10, xmm10
 vpcmpeqb xmm11, xmm12, xmm0
 vpmovzxbq ymm12, xmm11
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm11, ymm10, ymm6
 vpand   ymm6, ymm12, ymm1
 vpaddq  ymm6, ymm8, ymm6
 vpcmpeqb xmm8, xmm13, xmm0
 vpmovzxbq ymm8, xmm8
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm8, ymm9, ymm8
 vmovd   xmm9, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 141]
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 45], 1
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 77], 2
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 173], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 269]
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 109], 3
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 205], 2
 vpinsrb xmm12, xmm10, byte, ptr, [rcx, +, r14, +, 237], 3
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 301], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 397]
 vpcmpeqb xmm9, xmm9, xmm0
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 333], 2
 vpmovzxbq ymm9, xmm9
 vpinsrb xmm13, xmm10, byte, ptr, [rcx, +, r14, +, 365], 3
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 429], 1
 vpand   ymm9, ymm9, ymm1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 14]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 461], 2
 vpinsrb xmm14, xmm10, byte, ptr, [rcx, +, r14, +, 493], 3
 vpaddq  ymm10, ymm9, ymm7
 vpcmpeqb xmm7, xmm12, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm9, ymm11, ymm7
 vpcmpeqb xmm7, xmm13, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm7, ymm6, ymm7
 vpcmpeqb xmm6, xmm14, xmm0
 vpmovzxbq ymm6, xmm6
 vpand   ymm6, ymm6, ymm1
 vpaddq  ymm6, ymm8, ymm6
 vmovd   xmm8, ebp
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 46], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 142]
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 78], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 174], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 270]
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 110], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 206], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 302], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 398]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 238], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 334], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 430], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 15]
 vpcmpeqb xmm8, xmm8, xmm0
 vpmovzxbq ymm8, xmm8
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 366], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 462], 2
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm8, ymm10, ymm8
 vpaddq  ymm2, ymm8, ymm2
 vpcmpeqb xmm8, xmm11, xmm0
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 494], 3
 vpmovzxbq ymm8, xmm8
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm8, ymm9, ymm8
 vpaddq  ymm3, ymm8, ymm3
 vpcmpeqb xmm8, xmm12, xmm0
 vpmovzxbq ymm8, xmm8
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm7, ymm8, ymm7
 vpaddq  ymm4, ymm4, ymm7
 vpcmpeqb xmm7, xmm13, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm6, ymm6, ymm7
 vpaddq  ymm5, ymm5, ymm6
 vmovd   xmm6, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 143]
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 47], 1
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 79], 2
 vmovd   xmm7, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 271]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 175], 1
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 111], 3
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 207], 2
 vmovd   xmm8, ebp
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 303], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 399]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 239], 3
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 335], 2
 vpcmpeqb xmm6, xmm6, xmm0
 vpmovzxbq ymm6, xmm6
 vpinsrb xmm9, xmm8, byte, ptr, [rcx, +, r14, +, 367], 3
 vmovd   xmm8, ebp
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 431], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 16]
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 463], 2
 vpinsrb xmm10, xmm8, byte, ptr, [rcx, +, r14, +, 495], 3
 vpand   ymm8, ymm6, ymm1
 vpcmpeqb xmm6, xmm7, xmm0
 vpmovzxbq ymm6, xmm6
 vpand   ymm7, ymm6, ymm1
 vpcmpeqb xmm6, xmm9, xmm0
 vpmovzxbq ymm6, xmm6
 vpcmpeqb xmm9, xmm10, xmm0
 vpmovzxbq ymm10, xmm9
 vpand   ymm9, ymm6, ymm1
 vpand   ymm6, ymm10, ymm1
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 48], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 144]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 80], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 176], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 272]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 112], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 208], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 304], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 400]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 240], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 336], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 432], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 17]
 vpcmpeqb xmm10, xmm10, xmm0
 vpmovzxbq ymm10, xmm10
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 368], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 464], 2
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm8, ymm8, ymm10
 vpcmpeqb xmm10, xmm11, xmm0
 vpmovzxbq ymm10, xmm10
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 496], 3
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm7, ymm10, ymm7
 vpcmpeqb xmm10, xmm12, xmm0
 vpmovzxbq ymm10, xmm10
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm9, ymm9, ymm10
 vpcmpeqb xmm10, xmm13, xmm0
 vpmovzxbq ymm10, xmm10
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm10, ymm10, ymm6
 vmovd   xmm6, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 145]
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 49], 1
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 81], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 177], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 273]
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 113], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 209], 2
 vpinsrb xmm12, xmm11, byte, ptr, [rcx, +, r14, +, 241], 3
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 305], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 401]
 vpcmpeqb xmm6, xmm6, xmm0
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 337], 2
 vpmovzxbq ymm6, xmm6
 vpinsrb xmm13, xmm11, byte, ptr, [rcx, +, r14, +, 369], 3
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 433], 1
 vpand   ymm6, ymm6, ymm1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 18]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 465], 2
 vpinsrb xmm14, xmm11, byte, ptr, [rcx, +, r14, +, 497], 3
 vpaddq  ymm11, ymm8, ymm6
 vpcmpeqb xmm6, xmm12, xmm0
 vpmovzxbq ymm6, xmm6
 vpand   ymm6, ymm6, ymm1
 vpaddq  ymm6, ymm7, ymm6
 vpcmpeqb xmm7, xmm13, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm8, ymm9, ymm7
 vpcmpeqb xmm7, xmm14, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm9, ymm10, ymm7
 vmovd   xmm7, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 146]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 50], 1
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 82], 2
 vmovd   xmm10, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 274]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 178], 1
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 114], 3
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 210], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 306], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 402]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 242], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 338], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 434], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 19]
 vpcmpeqb xmm7, xmm7, xmm0
 vpmovzxbq ymm7, xmm7
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 370], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 466], 2
 vpand   ymm7, ymm7, ymm1
 vpcmpeqb xmm10, xmm10, xmm0
 vpmovzxbq ymm10, xmm10
 vpaddq  ymm7, ymm11, ymm7
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 498], 3
 vpcmpeqb xmm11, xmm12, xmm0
 vpand   ymm10, ymm10, ymm1
 vpmovzxbq ymm12, xmm11
 vpaddq  ymm11, ymm10, ymm6
 vpand   ymm6, ymm12, ymm1
 vpaddq  ymm6, ymm8, ymm6
 vpcmpeqb xmm8, xmm13, xmm0
 vpmovzxbq ymm8, xmm8
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm8, ymm9, ymm8
 vmovd   xmm9, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 147]
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 51], 1
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 83], 2
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 179], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 275]
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 115], 3
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 211], 2
 vpinsrb xmm12, xmm10, byte, ptr, [rcx, +, r14, +, 243], 3
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 307], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 403]
 vpcmpeqb xmm9, xmm9, xmm0
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 339], 2
 vpmovzxbq ymm9, xmm9
 vpinsrb xmm13, xmm10, byte, ptr, [rcx, +, r14, +, 371], 3
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 435], 1
 vpand   ymm9, ymm9, ymm1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 20]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 467], 2
 vpinsrb xmm14, xmm10, byte, ptr, [rcx, +, r14, +, 499], 3
 vpaddq  ymm10, ymm9, ymm7
 vpcmpeqb xmm7, xmm12, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm9, ymm11, ymm7
 vpcmpeqb xmm7, xmm13, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm7, ymm6, ymm7
 vpcmpeqb xmm6, xmm14, xmm0
 vpmovzxbq ymm6, xmm6
 vpand   ymm6, ymm6, ymm1
 vpaddq  ymm6, ymm8, ymm6
 vmovd   xmm8, ebp
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 52], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 148]
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 84], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 180], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 276]
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 116], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 212], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 308], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 404]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 244], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 340], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 436], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 21]
 vpcmpeqb xmm8, xmm8, xmm0
 vpmovzxbq ymm8, xmm8
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 372], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 468], 2
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm8, ymm10, ymm8
 vpaddq  ymm2, ymm8, ymm2
 vpcmpeqb xmm8, xmm11, xmm0
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 500], 3
 vpmovzxbq ymm8, xmm8
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm8, ymm9, ymm8
 vpaddq  ymm3, ymm8, ymm3
 vpcmpeqb xmm8, xmm12, xmm0
 vpmovzxbq ymm8, xmm8
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm7, ymm8, ymm7
 vpaddq  ymm4, ymm4, ymm7
 vpcmpeqb xmm7, xmm13, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm6, ymm6, ymm7
 vpaddq  ymm5, ymm5, ymm6
 vmovd   xmm6, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 149]
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 53], 1
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 85], 2
 vmovd   xmm7, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 277]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 181], 1
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 117], 3
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 213], 2
 vmovd   xmm8, ebp
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 309], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 405]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 245], 3
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 341], 2
 vpcmpeqb xmm6, xmm6, xmm0
 vpmovzxbq ymm6, xmm6
 vpinsrb xmm9, xmm8, byte, ptr, [rcx, +, r14, +, 373], 3
 vmovd   xmm8, ebp
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 437], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 22]
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 469], 2
 vpinsrb xmm10, xmm8, byte, ptr, [rcx, +, r14, +, 501], 3
 vpand   ymm8, ymm6, ymm1
 vpcmpeqb xmm6, xmm7, xmm0
 vpmovzxbq ymm6, xmm6
 vpand   ymm7, ymm6, ymm1
 vpcmpeqb xmm6, xmm9, xmm0
 vpmovzxbq ymm6, xmm6
 vpcmpeqb xmm9, xmm10, xmm0
 vpmovzxbq ymm10, xmm9
 vpand   ymm9, ymm6, ymm1
 vpand   ymm6, ymm10, ymm1
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 54], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 150]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 86], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 182], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 278]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 118], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 214], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 310], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 406]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 246], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 342], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 438], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 23]
 vpcmpeqb xmm10, xmm10, xmm0
 vpmovzxbq ymm10, xmm10
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 374], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 470], 2
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm8, ymm8, ymm10
 vpcmpeqb xmm10, xmm11, xmm0
 vpmovzxbq ymm10, xmm10
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 502], 3
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm7, ymm10, ymm7
 vpcmpeqb xmm10, xmm12, xmm0
 vpmovzxbq ymm10, xmm10
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm9, ymm9, ymm10
 vpcmpeqb xmm10, xmm13, xmm0
 vpmovzxbq ymm10, xmm10
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm10, ymm10, ymm6
 vmovd   xmm6, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 151]
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 55], 1
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 87], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 183], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 279]
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 119], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 215], 2
 vpinsrb xmm12, xmm11, byte, ptr, [rcx, +, r14, +, 247], 3
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 311], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 407]
 vpcmpeqb xmm6, xmm6, xmm0
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 343], 2
 vpmovzxbq ymm6, xmm6
 vpinsrb xmm13, xmm11, byte, ptr, [rcx, +, r14, +, 375], 3
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 439], 1
 vpand   ymm6, ymm6, ymm1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 24]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 471], 2
 vpinsrb xmm14, xmm11, byte, ptr, [rcx, +, r14, +, 503], 3
 vpaddq  ymm11, ymm8, ymm6
 vpcmpeqb xmm6, xmm12, xmm0
 vpmovzxbq ymm6, xmm6
 vpand   ymm6, ymm6, ymm1
 vpaddq  ymm6, ymm7, ymm6
 vpcmpeqb xmm7, xmm13, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm8, ymm9, ymm7
 vpcmpeqb xmm7, xmm14, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm9, ymm10, ymm7
 vmovd   xmm7, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 152]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 56], 1
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 88], 2
 vmovd   xmm10, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 280]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 184], 1
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 120], 3
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 216], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 312], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 408]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 248], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 344], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 440], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 25]
 vpcmpeqb xmm7, xmm7, xmm0
 vpmovzxbq ymm7, xmm7
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 376], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 472], 2
 vpand   ymm7, ymm7, ymm1
 vpcmpeqb xmm10, xmm10, xmm0
 vpmovzxbq ymm10, xmm10
 vpaddq  ymm7, ymm11, ymm7
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 504], 3
 vpcmpeqb xmm11, xmm12, xmm0
 vpand   ymm10, ymm10, ymm1
 vpmovzxbq ymm11, xmm11
 vpaddq  ymm10, ymm10, ymm6
 vpand   ymm6, ymm11, ymm1
 vpaddq  ymm6, ymm8, ymm6
 vpcmpeqb xmm8, xmm13, xmm0
 vpmovzxbq ymm8, xmm8
 vpand   ymm8, ymm8, ymm1
 vpaddq  ymm8, ymm9, ymm8
 vmovd   xmm9, ebp
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 57], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 153]
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 89], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 185], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 281]
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 121], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 217], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 313], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 409]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 249], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 345], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 441], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 26]
 vpcmpeqb xmm9, xmm9, xmm0
 vpmovzxbq ymm9, xmm9
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 377], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 473], 2
 vpand   ymm9, ymm9, ymm1
 vpaddq  ymm7, ymm9, ymm7
 vpcmpeqb xmm9, xmm11, xmm0
 vpmovzxbq ymm9, xmm9
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 505], 3
 vpand   ymm9, ymm9, ymm1
 vpaddq  ymm9, ymm10, ymm9
 vpcmpeqb xmm10, xmm12, xmm0
 vpmovzxbq ymm10, xmm10
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm6, ymm10, ymm6
 vpcmpeqb xmm10, xmm13, xmm0
 vpmovzxbq ymm10, xmm10
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm10, ymm8, ymm10
 vmovd   xmm8, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 154]
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 58], 1
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 90], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 186], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 282]
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 122], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 218], 2
 vpinsrb xmm12, xmm11, byte, ptr, [rcx, +, r14, +, 250], 3
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 314], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 410]
 vpcmpeqb xmm8, xmm8, xmm0
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 346], 2
 vpmovzxbq ymm8, xmm8
 vpinsrb xmm13, xmm11, byte, ptr, [rcx, +, r14, +, 378], 3
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 442], 1
 vpand   ymm8, ymm8, ymm1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 27]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 474], 2
 vpinsrb xmm14, xmm11, byte, ptr, [rcx, +, r14, +, 506], 3
 vpaddq  ymm11, ymm8, ymm7
 vpcmpeqb xmm7, xmm12, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm9, ymm9, ymm7
 vpcmpeqb xmm7, xmm13, xmm0
 vpmovzxbq ymm7, xmm7
 vpand   ymm7, ymm7, ymm1
 vpaddq  ymm8, ymm6, ymm7
 vpcmpeqb xmm6, xmm14, xmm0
 vpmovzxbq ymm6, xmm6
 vpand   ymm6, ymm6, ymm1
 vpaddq  ymm7, ymm10, ymm6
 vmovd   xmm6, ebp
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 59], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 155]
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 91], 2
 vmovd   xmm10, ebp
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 187], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 283]
 vpinsrb xmm6, xmm6, byte, ptr, [rcx, +, r14, +, 123], 3
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 219], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 315], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 411]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 251], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 347], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 443], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 28]
 vpcmpeqb xmm6, xmm6, xmm0
 vpmovzxbq ymm6, xmm6
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 379], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 475], 2
 vpand   ymm6, ymm6, ymm1
 vpaddq  ymm6, ymm11, ymm6
 vpaddq  ymm6, ymm2, ymm6
 vpcmpeqb xmm2, xmm10, xmm0
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 507], 3
 vpmovzxbq ymm2, xmm2
 vpand   ymm2, ymm2, ymm1
 vpaddq  ymm2, ymm9, ymm2
 vpaddq  ymm3, ymm3, ymm2
 vpcmpeqb xmm2, xmm12, xmm0
 vpmovzxbq ymm2, xmm2
 vpand   ymm2, ymm2, ymm1
 vpaddq  ymm2, ymm8, ymm2
 vpaddq  ymm2, ymm4, ymm2
 vpcmpeqb xmm4, xmm13, xmm0
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm4, ymm7, ymm4
 vpaddq  ymm4, ymm5, ymm4
 vmovd   xmm5, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 156]
 vpinsrb xmm5, xmm5, byte, ptr, [rcx, +, r14, +, 60], 1
 vpinsrb xmm5, xmm5, byte, ptr, [rcx, +, r14, +, 92], 2
 vmovd   xmm7, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 284]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 188], 1
 vpinsrb xmm5, xmm5, byte, ptr, [rcx, +, r14, +, 124], 3
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 220], 2
 vmovd   xmm8, ebp
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 316], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 412]
 vpinsrb xmm7, xmm7, byte, ptr, [rcx, +, r14, +, 252], 3
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 348], 2
 vmovd   xmm9, ebp
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 444], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 29]
 vpcmpeqb xmm5, xmm5, xmm0
 vpmovzxbq ymm5, xmm5
 vpinsrb xmm8, xmm8, byte, ptr, [rcx, +, r14, +, 380], 3
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 476], 2
 vpcmpeqb xmm7, xmm7, xmm0
 vpand   ymm5, ymm5, ymm1
 vpmovzxbq ymm7, xmm7
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 508], 3
 vpcmpeqb xmm8, xmm8, xmm0
 vpand   ymm10, ymm7, ymm1
 vpmovzxbq ymm8, xmm8
 vpand   ymm7, ymm8, ymm1
 vpcmpeqb xmm8, xmm9, xmm0
 vmovd   xmm9, ebp
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 61], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 157]
 vpmovzxbq ymm8, xmm8
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 93], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 189], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 285]
 vpand   ymm8, ymm8, ymm1
 vpinsrb xmm9, xmm9, byte, ptr, [rcx, +, r14, +, 125], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 221], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 317], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 413]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 253], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 349], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 445], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 30]
 vpcmpeqb xmm9, xmm9, xmm0
 vpmovzxbq ymm9, xmm9
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 381], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 477], 2
 vpand   ymm9, ymm9, ymm1
 vpaddq  ymm9, ymm9, ymm5
 vpcmpeqb xmm5, xmm11, xmm0
 vpmovzxbq ymm5, xmm5
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 509], 3
 vpand   ymm5, ymm5, ymm1
 vpaddq  ymm5, ymm10, ymm5
 vpcmpeqb xmm10, xmm12, xmm0
 vpmovzxbq ymm10, xmm10
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm7, ymm10, ymm7
 vpcmpeqb xmm10, xmm13, xmm0
 vpmovzxbq ymm10, xmm10
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm8, ymm8, ymm10
 vmovd   xmm10, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 158]
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 62], 1
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 94], 2
 vmovd   xmm11, ebp
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 286]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 190], 1
 vpinsrb xmm10, xmm10, byte, ptr, [rcx, +, r14, +, 126], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 222], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 318], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 414]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 254], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 350], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 446], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 31]
 vpcmpeqb xmm10, xmm10, xmm0
 vpmovzxbq ymm10, xmm10
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 382], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 478], 2
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm9, ymm9, ymm10
 vpcmpeqb xmm10, xmm11, xmm0
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 510], 3
 vpmovzxbq ymm10, xmm10
 vpcmpeqb xmm11, xmm12, xmm0
 vpmovzxbq ymm11, xmm11
 vpand   ymm10, ymm10, ymm1
 vpaddq  ymm10, ymm10, ymm5
 vpand   ymm5, ymm11, ymm1
 vpaddq  ymm7, ymm7, ymm5
 vpcmpeqb xmm5, xmm13, xmm0
 vpmovzxbq ymm5, xmm5
 vpand   ymm5, ymm5, ymm1
 vpaddq  ymm8, ymm8, ymm5
 vmovd   xmm5, ebp
 vpinsrb xmm5, xmm5, byte, ptr, [rcx, +, r14, +, 63], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 159]
 vpinsrb xmm5, xmm5, byte, ptr, [rcx, +, r14, +, 95], 2
 vmovd   xmm11, ebp
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 191], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 287]
 vpinsrb xmm5, xmm5, byte, ptr, [rcx, +, r14, +, 127], 3
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 223], 2
 vmovd   xmm12, ebp
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 319], 1
 movzx   ebp, byte, ptr, [rcx, +, r14, +, 415]
 vpinsrb xmm11, xmm11, byte, ptr, [rcx, +, r14, +, 255], 3
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 351], 2
 vmovd   xmm13, ebp
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 447], 1
 vpcmpeqb xmm5, xmm5, xmm0
 vpmovzxbq ymm5, xmm5
 vpinsrb xmm12, xmm12, byte, ptr, [rcx, +, r14, +, 383], 3
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 479], 2
 vpand   ymm5, ymm5, ymm1
 vpaddq  ymm5, ymm9, ymm5
 vpcmpeqb xmm9, xmm11, xmm0
 vpmovzxbq ymm9, xmm9
 vpinsrb xmm13, xmm13, byte, ptr, [rcx, +, r14, +, 511], 3
 vpaddq  ymm5, ymm6, ymm5
 vpand   ymm6, ymm9, ymm1
 vpcmpeqb xmm9, xmm12, xmm0
 vpmovzxbq ymm9, xmm9
 vpaddq  ymm6, ymm10, ymm6
 vpaddq  ymm3, ymm3, ymm6
 vpand   ymm6, ymm9, ymm1
 vpaddq  ymm6, ymm7, ymm6
 vpcmpeqb xmm7, xmm13, xmm0
 vpmovzxbq ymm9, xmm7
 vpaddq  ymm7, ymm2, ymm6
 vpand   ymm2, ymm9, ymm1
 vpaddq  ymm2, ymm8, ymm2
 vpaddq  ymm6, ymm4, ymm2
 cmp     rax, rbx
 jne     .LBB3_10
 vpaddq  ymm0, ymm3, ymm5                                                                                                                 
 vpaddq  ymm0, ymm7, ymm0
 vpaddq  ymm0, ymm6, ymm0
 vextracti128 xmm1, ymm0, 1
 vpaddq  xmm0, xmm0, xmm1
 vpshufd xmm1, xmm0, 238
 vpaddq  xmm0, xmm0, xmm1
 vmovq   rax, xmm0
 cmp     rsi, rbx
 je      .LBB3_16
 test    sil, 12                                                                                                                          
 je      .LBB3_13
.LBB3_6:                                                                                                                                  
 vpbroadcastb xmm0, byte, ptr, [rip, +, .LCPI3_3]                                                                                         
 vpbroadcastq ymm1, qword, ptr, [rip, +, __real@0000000000000001]
 add     rdi, 12
 vmovq   xmm2, rax
 mov     rax, rbx
 shl     rbx, 5
 and     rdi, rsi
 lea     rbx, [rbx, +, rcx, +, 127]
 mov     r14, rdi
 shl     r14, 5
 sub     rax, rdi
 add     r11, r14
 add     r14, rcx
.LBB3_7:
 movzx   ebp, byte, ptr, [rbx, -, 127]                                                                                                    
 vmovd   xmm3, ebp
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 95], 1
 movzx   ebp, byte, ptr, [rbx, -, 126]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 63], 2
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 31], 3
 vpcmpeqb xmm3, xmm3, xmm0
 vpmovzxbq ymm3, xmm3
 vpand   ymm3, ymm3, ymm1
 vpaddq  ymm2, ymm2, ymm3
 vmovd   xmm3, ebp
 movzx   ebp, byte, ptr, [rbx, -, 125]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 94], 1
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 62], 2
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 93], 1
 movzx   ebp, byte, ptr, [rbx, -, 124]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 30], 3
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 61], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 29], 3
 vpcmpeqb xmm3, xmm3, xmm0
 vpmovzxbq ymm3, xmm3
 vpcmpeqb xmm4, xmm4, xmm0
 vpand   ymm3, ymm3, ymm1
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vpaddq  ymm2, ymm2, ymm3
 vmovd   xmm3, ebp
 movzx   ebp, byte, ptr, [rbx, -, 123]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 92], 1
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 60], 2
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 91], 1
 movzx   ebp, byte, ptr, [rbx, -, 122]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 28], 3
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 59], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 27], 3
 vpcmpeqb xmm3, xmm3, xmm0
 vpmovzxbq ymm3, xmm3
 vpcmpeqb xmm4, xmm4, xmm0
 vpand   ymm3, ymm3, ymm1
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 90], 1
 movzx   ebp, byte, ptr, [rbx, -, 121]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 58], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 26], 3
 vpcmpeqb xmm4, xmm4, xmm0
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vpaddq  ymm2, ymm2, ymm3
 vmovd   xmm3, ebp
 movzx   ebp, byte, ptr, [rbx, -, 120]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 89], 1
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 57], 2
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 88], 1
 movzx   ebp, byte, ptr, [rbx, -, 119]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 25], 3
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 56], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 24], 3
 vpcmpeqb xmm3, xmm3, xmm0
 vpmovzxbq ymm3, xmm3
 vpcmpeqb xmm4, xmm4, xmm0
 vpand   ymm3, ymm3, ymm1
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 87], 1
 movzx   ebp, byte, ptr, [rbx, -, 118]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 55], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 23], 3
 vpcmpeqb xmm4, xmm4, xmm0
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 86], 1
 movzx   ebp, byte, ptr, [rbx, -, 117]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 54], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 22], 3
 vpcmpeqb xmm4, xmm4, xmm0
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vpaddq  ymm2, ymm2, ymm3
 vmovd   xmm3, ebp
 movzx   ebp, byte, ptr, [rbx, -, 116]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 85], 1
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 53], 2
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 84], 1
 movzx   ebp, byte, ptr, [rbx, -, 115]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 21], 3
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 52], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 20], 3
 vpcmpeqb xmm3, xmm3, xmm0
 vpmovzxbq ymm3, xmm3
 vpcmpeqb xmm4, xmm4, xmm0
 vpand   ymm3, ymm3, ymm1
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vmovd   xmm4, ebp
 movzx   ebp, byte, ptr, [rbx, -, 114]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 83], 1
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 51], 2
 vmovd   xmm5, ebp
 vpinsrb xmm5, xmm5, byte, ptr, [rbx, -, 82], 1
 movzx   ebp, byte, ptr, [rbx, -, 113]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 19], 3
 vpinsrb xmm5, xmm5, byte, ptr, [rbx, -, 50], 2
 vpinsrb xmm5, xmm5, byte, ptr, [rbx, -, 18], 3
 vpcmpeqb xmm4, xmm4, xmm0
 vpmovzxbq ymm4, xmm4
 vpcmpeqb xmm5, xmm5, xmm0
 vpand   ymm4, ymm4, ymm1
 vpmovzxbq ymm5, xmm5
 vpaddq  ymm3, ymm3, ymm4
 vpand   ymm4, ymm5, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 81], 1
 movzx   ebp, byte, ptr, [rbx, -, 112]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 49], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 17], 3
 vpcmpeqb xmm4, xmm4, xmm0
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vpaddq  ymm2, ymm2, ymm3
 vmovd   xmm3, ebp
 movzx   ebp, byte, ptr, [rbx, -, 111]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 80], 1
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 48], 2
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 79], 1
 movzx   ebp, byte, ptr, [rbx, -, 110]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 16], 3
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 47], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 15], 3
 vpcmpeqb xmm3, xmm3, xmm0
 vpmovzxbq ymm3, xmm3
 vpcmpeqb xmm4, xmm4, xmm0
 vpand   ymm3, ymm3, ymm1
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 78], 1
 movzx   ebp, byte, ptr, [rbx, -, 109]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 46], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 14], 3
 vpcmpeqb xmm4, xmm4, xmm0
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vmovd   xmm4, ebp
 movzx   ebp, byte, ptr, [rbx, -, 108]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 77], 1
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 45], 2
 vmovd   xmm5, ebp
 vpinsrb xmm5, xmm5, byte, ptr, [rbx, -, 76], 1
 movzx   ebp, byte, ptr, [rbx, -, 107]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 13], 3
 vpinsrb xmm5, xmm5, byte, ptr, [rbx, -, 44], 2
 vpinsrb xmm5, xmm5, byte, ptr, [rbx, -, 12], 3
 vpcmpeqb xmm4, xmm4, xmm0
 vpmovzxbq ymm4, xmm4
 vpcmpeqb xmm5, xmm5, xmm0
 vpand   ymm4, ymm4, ymm1
 vpmovzxbq ymm5, xmm5
 vpaddq  ymm3, ymm3, ymm4
 vpand   ymm4, ymm5, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 75], 1
 movzx   ebp, byte, ptr, [rbx, -, 106]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 43], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 11], 3
 vpcmpeqb xmm4, xmm4, xmm0
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vpaddq  ymm2, ymm2, ymm3
 vmovd   xmm3, ebp
 movzx   ebp, byte, ptr, [rbx, -, 105]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 74], 1
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 42], 2
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 73], 1
 movzx   ebp, byte, ptr, [rbx, -, 104]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 10], 3
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 41], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 9], 3
 vpcmpeqb xmm3, xmm3, xmm0
 vpmovzxbq ymm3, xmm3
 vpcmpeqb xmm4, xmm4, xmm0
 vpand   ymm3, ymm3, ymm1
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 72], 1
 movzx   ebp, byte, ptr, [rbx, -, 103]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 40], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 8], 3
 vpcmpeqb xmm4, xmm4, xmm0
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vmovd   xmm4, ebp
 movzx   ebp, byte, ptr, [rbx, -, 102]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 71], 1
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 39], 2
 vmovd   xmm5, ebp
 vpinsrb xmm5, xmm5, byte, ptr, [rbx, -, 70], 1
 movzx   ebp, byte, ptr, [rbx, -, 101]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 7], 3
 vpinsrb xmm5, xmm5, byte, ptr, [rbx, -, 38], 2
 vpinsrb xmm5, xmm5, byte, ptr, [rbx, -, 6], 3
 vpcmpeqb xmm4, xmm4, xmm0
 vpmovzxbq ymm4, xmm4
 vpcmpeqb xmm5, xmm5, xmm0
 vpand   ymm4, ymm4, ymm1
 vpmovzxbq ymm5, xmm5
 vpaddq  ymm3, ymm3, ymm4
 vpand   ymm4, ymm5, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 69], 1
 movzx   ebp, byte, ptr, [rbx, -, 100]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 37], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 5], 3
 vpcmpeqb xmm4, xmm4, xmm0
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 68], 1
 movzx   ebp, byte, ptr, [rbx, -, 99]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 36], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 4], 3
 vpcmpeqb xmm4, xmm4, xmm0
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vpaddq  ymm2, ymm2, ymm3
 vmovd   xmm3, ebp
 movzx   ebp, byte, ptr, [rbx, -, 98]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 67], 1
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 35], 2
 vmovd   xmm4, ebp
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 66], 1
 movzx   ebp, byte, ptr, [rbx, -, 97]
 vpinsrb xmm3, xmm3, byte, ptr, [rbx, -, 3], 3
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 34], 2
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 2], 3
 vpcmpeqb xmm3, xmm3, xmm0
 vpmovzxbq ymm3, xmm3
 vpcmpeqb xmm4, xmm4, xmm0
 vpand   ymm3, ymm3, ymm1
 vpmovzxbq ymm4, xmm4
 vpand   ymm4, ymm4, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vmovd   xmm4, ebp
 movzx   ebp, byte, ptr, [rbx, -, 96]
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 65], 1
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 33], 2
 vmovd   xmm5, ebp
 vpinsrb xmm5, xmm5, byte, ptr, [rbx, -, 64], 1
 vpinsrb xmm4, xmm4, byte, ptr, [rbx, -, 1], 3
 vpinsrb xmm5, xmm5, byte, ptr, [rbx, -, 32], 2
 vpinsrb xmm5, xmm5, byte, ptr, [rbx], 3
 sub     rbx, -128
 add     rax, 4
 vpcmpeqb xmm4, xmm4, xmm0
 vpmovzxbq ymm4, xmm4
 vpcmpeqb xmm5, xmm5, xmm0
 vpand   ymm4, ymm4, ymm1
 vpmovzxbq ymm5, xmm5
 vpaddq  ymm3, ymm3, ymm4
 vpand   ymm4, ymm5, ymm1
 vpaddq  ymm3, ymm3, ymm4
 vpaddq  ymm2, ymm2, ymm3
 jne     .LBB3_7
 vextracti128 xmm0, ymm2, 1                                                                                                               
 vpaddq  xmm0, xmm2, xmm0
 vpshufd xmm1, xmm0, 238
 vpaddq  xmm0, xmm0, xmm1
 vmovq   rax, xmm0
 cmp     rsi, rdi
 jne     .LBB3_14
 jmp     .LBB3_16                                                                                                                         
.LBB3_13:                                                                                                                                 
 shl     rbx, 5                                                                                                                           
 add     r11, rbx
 add     rbx, rcx
 mov     r14, rbx
.LBB3_14:
 vpbroadcastb ymm0, byte, ptr, [rip, +, .LCPI3_3]                                                                                         
.LBB3_15:
 vpcmpeqb ymm1, ymm0, ymmword, ptr, [r14]                                                                                                 
 mov     r14, r11
 vpmovmskb esi, ymm1
 popcnt  esi, esi
 add     rax, rsi
 cmp     r11, r8
 lea     r11, [r11, +, 32]
 jne     .LBB3_15
.LBB3_16:                                                                                                                                 
 test    r9, r9                                                                                                                           
 je      .LBB3_24
 cmp     r9d, 8                                                                                                                           
 jae     .LBB3_19
 mov     r11, r8                                                                                                                          
 jmp     .LBB3_22
.LBB3_19:                                                                                                                                 
 vpbroadcastb xmm2, byte, ptr, [rip, +, .LCPI3_3]                                                                                         
 vpbroadcastq ymm3, qword, ptr, [rip, +, __real@0000000000000001]
 and     edx, 24
 vmovq   xmm0, rax
 lea     rax, [r10, +, rcx, +, 4]
 vpxor   xmm1, xmm1, xmm1
 xor     ecx, ecx
 lea     r11, [r8, +, rdx]
.LBB3_20:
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
 jne     .LBB3_20
 vpaddq  ymm0, ymm1, ymm0                                                                                                                 
 vextracti128 xmm1, ymm0, 1
 vpaddq  xmm0, xmm0, xmm1
 vpshufd xmm1, xmm0, 238
 vpaddq  xmm0, xmm0, xmm1
 vmovq   rax, xmm0
 cmp     r9d, edx
 je      .LBB3_24
.LBB3_22:                                                                                                                                 
 add     r8, r9                                                                                                                           
.LBB3_23:
 xor     ecx, ecx                                                                                                                         
 cmp     byte, ptr, [r11], 32
 lea     r11, [r11, +, 1]
 sete    cl
 add     rax, rcx
 cmp     r11, r8
 jne     .LBB3_23
.LBB3_24:                                                                                                                                 
 vmovaps xmm6, xmmword, ptr, [rsp]                                                                                                        
 vmovaps xmm7, xmmword, ptr, [rsp, +, 16]
 vmovaps xmm8, xmmword, ptr, [rsp, +, 32]
 vmovaps xmm9, xmmword, ptr, [rsp, +, 48]
 vmovaps xmm10, xmmword, ptr, [rsp, +, 64]
 vmovaps xmm11, xmmword, ptr, [rsp, +, 80]
 vmovaps xmm12, xmmword, ptr, [rsp, +, 96]
 vmovaps xmm13, xmmword, ptr, [rsp, +, 112]
 vmovaps xmm14, xmmword, ptr, [rsp, +, 128]
 add     rsp, 144
 pop     rbx
 pop     rbp
 pop     rdi
 pop     rsi
 pop     r14
 vzeroupper
 ret