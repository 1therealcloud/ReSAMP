.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_882de4:byte
public __rpSkinIntelSSEMatrixBlend2Weights
public loc_7caf6b
public loc_7cb03e
public loc_7cb050
public loc_7cb175
public loc_7cb182
.text segment byte public use32 'CODE'
__rpSkinIntelSSEMatrixBlend2Weights:
push ebx
mov ebx, esp
push ecx
and esp, 0FFFFFFF0h
add esp, 4
push ebp
mov ebp, esp
sub esp, 018h
push esi
push edi
mov ecx, dword ptr [ebx + 8]
mov edi, dword ptr [ebx + 0Ch]
mov esi, dword ptr [ebx + 010h]
loc_7caf6b:
mov eax, dword ptr [edi]
cmp eax, dword ptr ds:[unk_882de4]
jb near ptr loc_7cb050
mov eax, dword ptr [esi]
mov edx, dword ptr [ebx + 014h]
and eax, 0FFh
shl eax, 6
add edx, eax
mov eax, dword ptr [ebx + 01Ch]
movss xmm0, dword ptr [eax]
movss xmm1, dword ptr [eax + 4]
movss xmm2, dword ptr [eax + 8]
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 0
shufps xmm2, xmm2, 0
db 0Fh,028h,01Ah ; movaps xmm3, xmmword ptr [edx]
db 0Fh,028h,062h,010h ; movaps xmm4, xmmword ptr [edx + 0x10]
db 0Fh,028h,06Ah,020h ; movaps xmm5, xmmword ptr [edx + 0x20]
db 0Fh,028h,072h,030h ; movaps xmm6, xmmword ptr [edx + 0x30]
mulps xmm0, xmm3
mulps xmm1, xmm4
mulps xmm2, xmm5
addps xmm1, xmm0
addps xmm2, xmm6
add eax, 0Ch
mov dword ptr [ebx + 01Ch], eax
addps xmm2, xmm1
mov eax, dword ptr [ebx + 018h]
movhlps xmm0, xmm2
movss dword ptr [eax], xmm2
shufps xmm2, xmm2, 0E5h
movss dword ptr [eax + 4], xmm2
movss dword ptr [eax + 8], xmm0
add eax, dword ptr [ebx + 028h]
mov dword ptr [ebx + 018h], eax
mov eax, dword ptr [ebx + 024h]
test eax, eax
je short loc_7cb03e
movss xmm0, dword ptr [eax]
movss xmm1, dword ptr [eax + 4]
movss xmm2, dword ptr [eax + 8]
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 0
shufps xmm2, xmm2, 0
mulps xmm0, xmm3
mulps xmm1, xmm4
mulps xmm2, xmm5
addps xmm1, xmm0
add eax, 0Ch
mov dword ptr [ebx + 024h], eax
addps xmm2, xmm1
mov eax, dword ptr [ebx + 020h]
movhlps xmm0, xmm2
movss dword ptr [eax], xmm2
shufps xmm2, xmm2, 0E5h
movss dword ptr [eax + 4], xmm2
movss dword ptr [eax + 8], xmm0
add eax, dword ptr [ebx + 028h]
mov dword ptr [ebx + 020h], eax
loc_7cb03e:
add edi, 010h
add esi, 4
dec ecx
jne near ptr loc_7caf6b
jmp near ptr loc_7cb182
loc_7cb050:
movss xmm0, dword ptr [edi]
mov eax, dword ptr [esi]
shufps xmm0, xmm0, 0
and eax, 0FFh
db 0Fh,029h,045h,0F0h ; movaps xmmword ptr [ebp - 0x10], xmm0
mov edx, dword ptr [ebx + 014h]
shl eax, 6
add eax, edx
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
db 0Fh,028h,048h,010h ; movaps xmm1, xmmword ptr [eax + 0x10]
db 0Fh,028h,050h,020h ; movaps xmm2, xmmword ptr [eax + 0x20]
db 0Fh,028h,058h,030h ; movaps xmm3, xmmword ptr [eax + 0x30]
db 0Fh,059h,045h,0F0h ; mulps xmm0, xmmword ptr [ebp - 0x10]
db 0Fh,059h,04Dh,0F0h ; mulps xmm1, xmmword ptr [ebp - 0x10]
db 0Fh,059h,055h,0F0h ; mulps xmm2, xmmword ptr [ebp - 0x10]
db 0Fh,059h,05Dh,0F0h ; mulps xmm3, xmmword ptr [ebp - 0x10]
movss xmm4, dword ptr [edi + 4]
mov eax, dword ptr [esi]
shufps xmm4, xmm4, 0
and eax, 0FF00h
db 0Fh,029h,065h,0F0h ; movaps xmmword ptr [ebp - 0x10], xmm4
shr eax, 2
add eax, edx
db 0Fh,028h,020h ; movaps xmm4, xmmword ptr [eax]
db 0Fh,028h,068h,010h ; movaps xmm5, xmmword ptr [eax + 0x10]
db 0Fh,028h,070h,020h ; movaps xmm6, xmmword ptr [eax + 0x20]
db 0Fh,028h,078h,030h ; movaps xmm7, xmmword ptr [eax + 0x30]
db 0Fh,059h,065h,0F0h ; mulps xmm4, xmmword ptr [ebp - 0x10]
db 0Fh,059h,06Dh,0F0h ; mulps xmm5, xmmword ptr [ebp - 0x10]
db 0Fh,059h,075h,0F0h ; mulps xmm6, xmmword ptr [ebp - 0x10]
db 0Fh,059h,07Dh,0F0h ; mulps xmm7, xmmword ptr [ebp - 0x10]
addps xmm4, xmm0
addps xmm5, xmm1
addps xmm6, xmm2
addps xmm7, xmm3
mov eax, dword ptr [ebx + 01Ch]
movss xmm0, dword ptr [eax]
movss xmm1, dword ptr [eax + 4]
movss xmm2, dword ptr [eax + 8]
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 0
shufps xmm2, xmm2, 0
mulps xmm0, xmm4
mulps xmm1, xmm5
mulps xmm2, xmm6
addps xmm1, xmm0
addps xmm2, xmm7
add eax, 0Ch
mov dword ptr [ebx + 01Ch], eax
addps xmm2, xmm1
mov eax, dword ptr [ebx + 018h]
movss dword ptr [eax], xmm2
movhlps xmm0, xmm2
shufps xmm2, xmm2, 0E5h
movss dword ptr [eax + 4], xmm2
movss dword ptr [eax + 8], xmm0
add eax, dword ptr [ebx + 028h]
mov dword ptr [ebx + 018h], eax
mov eax, dword ptr [ebx + 024h]
test eax, eax
je short loc_7cb175
movss xmm0, dword ptr [eax]
movss xmm1, dword ptr [eax + 4]
movss xmm2, dword ptr [eax + 8]
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 0
shufps xmm2, xmm2, 0
mulps xmm0, xmm4
mulps xmm1, xmm5
mulps xmm2, xmm6
addps xmm1, xmm0
add eax, 0Ch
mov dword ptr [ebx + 024h], eax
addps xmm2, xmm1
mov eax, dword ptr [ebx + 020h]
movss dword ptr [eax], xmm2
movhlps xmm0, xmm2
shufps xmm2, xmm2, 0E5h
movss dword ptr [eax + 4], xmm2
movss dword ptr [eax + 8], xmm0
add eax, dword ptr [ebx + 028h]
mov dword ptr [ebx + 020h], eax
loc_7cb175:
add edi, 010h
add esi, 4
dec ecx
jne near ptr loc_7caf6b
loc_7cb182:
pop edi
pop esi
mov esp, ebp
pop ebp
mov esp, ebx
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
