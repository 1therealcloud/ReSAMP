.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwIntelSSEAlignedMatrixMultiply
.text segment byte public use32 'CODE'
__rwIntelSSEAlignedMatrixMultiply:
push ebx
mov ecx, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 8]
prefetchnta byte ptr [ecx + 020h]
db 0Fh,028h,019h ; movaps xmm3, xmmword ptr [ecx]
db 0Fh,028h,061h,010h ; movaps xmm4, xmmword ptr [ecx + 0x10]
db 0Fh,028h,069h,020h ; movaps xmm5, xmmword ptr [ecx + 0x20]
db 0Fh,028h,071h,030h ; movaps xmm6, xmmword ptr [ecx + 0x30]
db 0Fh,028h,0Bh ; movaps xmm1, xmmword ptr [ebx]
shufps xmm3, xmm3, 0A4h
shufps xmm4, xmm4, 0A4h
shufps xmm5, xmm5, 0A4h
shufps xmm6, xmm6, 0A4h
movaps xmm0, xmm1
movaps xmm2, xmm1
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 055h
shufps xmm2, xmm2, 0AAh
mulps xmm0, xmm3
mulps xmm1, xmm4
mulps xmm2, xmm5
addps xmm0, xmm1
prefetchnta byte ptr [ebx + 020h]
db 0Fh,028h,04Bh,010h ; movaps xmm1, xmmword ptr [ebx + 0x10]
addps xmm0, xmm2
db 0Fh,029h,00h ; movaps xmmword ptr [eax], xmm0
movaps xmm0, xmm1
movaps xmm2, xmm1
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 055h
shufps xmm2, xmm2, 0AAh
mulps xmm0, xmm3
mulps xmm1, xmm4
mulps xmm2, xmm5
addps xmm0, xmm1
db 0Fh,028h,04Bh,020h ; movaps xmm1, xmmword ptr [ebx + 0x20]
addps xmm0, xmm2
db 0Fh,029h,040h,010h ; movaps xmmword ptr [eax + 0x10], xmm0
movaps xmm0, xmm1
movaps xmm2, xmm1
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 055h
shufps xmm2, xmm2, 0AAh
mulps xmm0, xmm3
mulps xmm1, xmm4
mulps xmm2, xmm5
addps xmm0, xmm1
db 0Fh,028h,04Bh,030h ; movaps xmm1, xmmword ptr [ebx + 0x30]
addps xmm0, xmm2
db 0Fh,029h,040h,020h ; movaps xmmword ptr [eax + 0x20], xmm0
movaps xmm0, xmm1
movaps xmm2, xmm1
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 055h
shufps xmm2, xmm2, 0AAh
mulps xmm0, xmm3
mulps xmm1, xmm4
mulps xmm2, xmm5
addps xmm0, xmm1
mov edx, dword ptr [ebx + 0Ch]
addps xmm2, xmm6
and edx, dword ptr [ecx + 0Ch]
addps xmm0, xmm2
mov dword ptr [eax + 0Ch], edx
db 0Fh,029h,040h,030h ; movaps xmmword ptr [eax + 0x30], xmm0
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
