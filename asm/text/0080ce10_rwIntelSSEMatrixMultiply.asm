.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwIntelSSEMatrixMultiply
public loc_80ce3a
public loc_80ce49
public loc_80ce56
public loc_80ce59
public loc_80ce99
public loc_80ce9d
public loc_80ceac
public loc_80ceaf
public loc_80cedb
public loc_80cedf
public loc_80ceef
public loc_80cef3
public loc_80cf1f
public loc_80cf23
public loc_80cf33
public loc_80cf37
public loc_80cf71
public loc_80cf75
.text segment byte public use32 'CODE'
__rwIntelSSEMatrixMultiply:
push ebp
mov ebp, esp
push ebx
mov ecx, dword ptr [ebp + 010h]
mov ebx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 8]
prefetchnta byte ptr [ecx + 020h]
test ecx, 0Fh
je short loc_80ce3a
db 0Fh,010h,019h ; movups xmm3, xmmword ptr [ecx]
db 0Fh,010h,061h,010h ; movups xmm4, xmmword ptr [ecx + 0x10]
db 0Fh,010h,069h,020h ; movups xmm5, xmmword ptr [ecx + 0x20]
db 0Fh,010h,071h,030h ; movups xmm6, xmmword ptr [ecx + 0x30]
jmp short loc_80ce49
loc_80ce3a:
db 0Fh,028h,019h ; movaps xmm3, xmmword ptr [ecx]
db 0Fh,028h,061h,010h ; movaps xmm4, xmmword ptr [ecx + 0x10]
db 0Fh,028h,069h,020h ; movaps xmm5, xmmword ptr [ecx + 0x20]
db 0Fh,028h,071h,030h ; movaps xmm6, xmmword ptr [ecx + 0x30]
loc_80ce49:
test ebx, 0Fh
je short loc_80ce56
db 0Fh,010h,0Bh ; movups xmm1, xmmword ptr [ebx]
jmp short loc_80ce59
loc_80ce56:
db 0Fh,028h,0Bh ; movaps xmm1, xmmword ptr [ebx]
loc_80ce59:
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
test ebx, 0Fh
je short loc_80ce99
db 0Fh,010h,04Bh,010h ; movups xmm1, xmmword ptr [ebx + 0x10]
jmp short loc_80ce9d
loc_80ce99:
db 0Fh,028h,04Bh,010h ; movaps xmm1, xmmword ptr [ebx + 0x10]
loc_80ce9d:
addps xmm0, xmm2
test eax, 0Fh
je short loc_80ceac
db 0Fh,011h,00h ; movups xmmword ptr [eax], xmm0
jmp short loc_80ceaf
loc_80ceac:
db 0Fh,029h,00h ; movaps xmmword ptr [eax], xmm0
loc_80ceaf:
movaps xmm0, xmm1
movaps xmm2, xmm1
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 055h
shufps xmm2, xmm2, 0AAh
mulps xmm0, xmm3
mulps xmm1, xmm4
mulps xmm2, xmm5
addps xmm0, xmm1
test ebx, 0Fh
je short loc_80cedb
db 0Fh,010h,04Bh,020h ; movups xmm1, xmmword ptr [ebx + 0x20]
jmp short loc_80cedf
loc_80cedb:
db 0Fh,028h,04Bh,020h ; movaps xmm1, xmmword ptr [ebx + 0x20]
loc_80cedf:
addps xmm0, xmm2
test eax, 0Fh
je short loc_80ceef
db 0Fh,011h,040h,010h ; movups xmmword ptr [eax + 0x10], xmm0
jmp short loc_80cef3
loc_80ceef:
db 0Fh,029h,040h,010h ; movaps xmmword ptr [eax + 0x10], xmm0
loc_80cef3:
movaps xmm0, xmm1
movaps xmm2, xmm1
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 055h
shufps xmm2, xmm2, 0AAh
mulps xmm0, xmm3
mulps xmm1, xmm4
mulps xmm2, xmm5
addps xmm0, xmm1
test ebx, 0Fh
je short loc_80cf1f
db 0Fh,010h,04Bh,030h ; movups xmm1, xmmword ptr [ebx + 0x30]
jmp short loc_80cf23
loc_80cf1f:
db 0Fh,028h,04Bh,030h ; movaps xmm1, xmmword ptr [ebx + 0x30]
loc_80cf23:
addps xmm0, xmm2
test eax, 0Fh
je short loc_80cf33
db 0Fh,011h,040h,020h ; movups xmmword ptr [eax + 0x20], xmm0
jmp short loc_80cf37
loc_80cf33:
db 0Fh,029h,040h,020h ; movaps xmmword ptr [eax + 0x20], xmm0
loc_80cf37:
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
test eax, 0Fh
je short loc_80cf71
db 0Fh,011h,040h,030h ; movups xmmword ptr [eax + 0x30], xmm0
jmp short loc_80cf75
loc_80cf71:
db 0Fh,029h,040h,030h ; movaps xmmword ptr [eax + 0x30], xmm0
loc_80cf75:
pop ebx
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
