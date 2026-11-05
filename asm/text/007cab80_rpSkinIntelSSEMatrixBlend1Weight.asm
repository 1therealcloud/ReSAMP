.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpSkinIntelSSEMatrixBlend1Weight
public loc_7cab92
public loc_7cac50
.text segment byte public use32 'CODE'
__rpSkinIntelSSEMatrixBlend1Weight:
push ebp
mov ebp, esp
push ebx
push esi
push edi
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ebp + 024h]
mov esi, dword ptr [ebp + 018h]
mov edi, dword ptr [ebp + 020h]
loc_7cab92:
movss xmm0, dword ptr [esi]
movss xmm1, dword ptr [esi + 4]
movss xmm2, dword ptr [esi + 8]
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 0
shufps xmm2, xmm2, 0
mov ebx, dword ptr [ebp + 0Ch]
xor eax, eax
mov al, byte ptr [ebx]
add ebx, 4
mov dword ptr [ebp + 0Ch], ebx
shl eax, 6
mov ebx, dword ptr [ebp + 010h]
lea ebx, [ebx + eax*1]
db 0Fh,028h,01Bh ; movaps xmm3, xmmword ptr [ebx]
db 0Fh,028h,063h,010h ; movaps xmm4, xmmword ptr [ebx + 0x10]
db 0Fh,028h,06Bh,020h ; movaps xmm5, xmmword ptr [ebx + 0x20]
db 0Fh,028h,073h,030h ; movaps xmm6, xmmword ptr [ebx + 0x30]
mulps xmm0, xmm3
mulps xmm1, xmm4
mulps xmm2, xmm5
addps xmm1, xmm0
addps xmm2, xmm6
mov eax, dword ptr [ebp + 014h]
addps xmm2, xmm1
add esi, 0Ch
movss dword ptr [eax], xmm2
movhlps xmm0, xmm2
shufps xmm2, xmm2, 0E5h
movss dword ptr [eax + 4], xmm2
movss dword ptr [eax + 8], xmm0
add eax, edx
mov dword ptr [ebp + 014h], eax
test edi, edi
je short loc_7cac50
movss xmm0, dword ptr [edi]
movss xmm1, dword ptr [edi + 4]
movss xmm2, dword ptr [edi + 8]
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 0
shufps xmm2, xmm2, 0
mulps xmm0, xmm3
mulps xmm1, xmm4
mulps xmm2, xmm5
addps xmm1, xmm0
mov eax, dword ptr [ebp + 01Ch]
addps xmm2, xmm1
add edi, 0Ch
movss dword ptr [eax], xmm2
movhlps xmm0, xmm2
shufps xmm2, xmm2, 0E5h
movss dword ptr [eax + 4], xmm2
movss dword ptr [eax + 8], xmm0
add eax, edx
mov dword ptr [ebp + 01Ch], eax
loc_7cac50:
dec ecx
jne near ptr loc_7cab92
pop edi
pop esi
pop ebx
pop ebp
ret
db 090h,090h,090h,090h
.text ends
end
