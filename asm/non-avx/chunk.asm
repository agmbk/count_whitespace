count_whitespace::count_whitespaces_chunk:
 push    rsi
 mov     r10, rdx
 and     r10, -32
 mov     r8d, edx
 and     r8d, 31
 test    r10, r10
 je      .LBB3_1
 xor     r9d, r9d
 movdqa  xmm0, xmmword, ptr, [rip, +, __xmm@20202020202020202020202020202020]
 xor     eax, eax
.LBB3_3:
 movdqu  xmm1, xmmword, ptr, [rcx, +, r9]                                                                                                 
 movdqu  xmm2, xmmword, ptr, [rcx, +, r9, +, 16]
 pcmpeqb xmm1, xmm0
 pmovmskb r11d, xmm1
 pcmpeqb xmm2, xmm0
 pmovmskb esi, xmm2
 shl     esi, 16
 or      esi, r11d
 mov     r11d, esi
 shr     r11d
 and     r11d, 1431655765
 sub     esi, r11d
 mov     r11d, esi
 and     r11d, 858993459
 shr     esi, 2
 and     esi, 858993459
 add     esi, r11d
 mov     r11d, esi
 shr     r11d, 4
 add     r11d, esi
 and     r11d, 252645135
 imul    r11d, r11d, 16843009
 shr     r11d, 24
 add     rax, r11
 add     r9, 32
 cmp     r10, r9
 jne     .LBB3_3
 test    r8, r8                                                                                                                           
 jne     .LBB3_5
 jmp     .LBB3_12                                                                                                                         
.LBB3_1:                                                                                                                                  
 xor     eax, eax                                                                                                                         
 test    r8, r8
 je      .LBB3_12
.LBB3_5:                                                                                                                                  
 lea     r9, [rcx, +, r10]                                                                                                                
 cmp     r8d, 4
 jae     .LBB3_7
 mov     r11, r9                                                                                                                          
 jmp     .LBB3_10
.LBB3_7:                                                                                                                                  
 and     edx, 28                                                                                                                          
 lea     r11, [r9, +, rdx]
 movq    xmm1, rax
 lea     rax, [r10, +, rcx]
 add     rax, 2
 pxor    xmm0, xmm0
 xor     ecx, ecx
 movdqa  xmm2, xmmword, ptr, [rip, +, __xmm@00000000000000000000000000002020]
 movdqa  xmm3, xmmword, ptr, [rip, +, __xmm@00000000000000010000000000000001]
.LBB3_8:
 movzx   r10d, word, ptr, [rax, +, rcx, -, 2]                                                                                             
 movd    xmm4, r10d
 movzx   r10d, word, ptr, [rax, +, rcx]
 movd    xmm5, r10d
 pcmpeqb xmm4, xmm2
 punpcklbw xmm4, xmm4
 pshuflw xmm4, xmm4, 212
 pshufd  xmm4, xmm4, 212
 pand    xmm4, xmm3
 paddq   xmm1, xmm4
 pcmpeqb xmm5, xmm2
 punpcklbw xmm5, xmm5
 pshuflw xmm4, xmm5, 212
 pshufd  xmm4, xmm4, 212
 pand    xmm4, xmm3
 paddq   xmm0, xmm4
 add     rcx, 4
 cmp     rdx, rcx
 jne     .LBB3_8
 paddq   xmm0, xmm1                                                                                                                       
 pshufd  xmm1, xmm0, 238
 paddq   xmm1, xmm0
 movq    rax, xmm1
 cmp     r8d, edx
 je      .LBB3_12
.LBB3_10:                                                                                                                                 
 add     r9, r8                                                                                                                           
.LBB3_11:
 xor     ecx, ecx                                                                                                                         
 cmp     byte, ptr, [r11], 32
 lea     r11, [r11, +, 1]
 sete    cl
 add     rax, rcx
 cmp     r11, r9
 jne     .LBB3_11
.LBB3_12:                                                                                                                                 
 pop     rsi                                                                                                                              
 ret