.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_882de4:byte
extern unk_882de8:byte
public __rpSkinIntelSSEMatrixBlend
public loc_7cac7b
public loc_7cad4e
public loc_7cad60
public loc_7cae85
public loc_7caf2c
public loc_7caf39
.text segment byte public use32 'CODE'
__rpSkinIntelSSEMatrixBlend:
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
loc_7cac7b:
mov eax, dword ptr [edi]
cmp eax, dword ptr ds:[unk_882de4]
jb near ptr loc_7cad60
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
je short loc_7cad4e
movss xmm0, dword ptr [eax]
movss xmm1, dword ptr [eax + 4]
movss xmm2, dword ptr [eax + 8]
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 0
shufps xmm2, xmm2, 0
add eax, 0Ch
mulps xmm0, xmm3
mulps xmm1, xmm4
mulps xmm2, xmm5
addps xmm1, xmm0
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
loc_7cad4e:
add edi, 010h
add esi, 4
dec ecx
jne near ptr loc_7cac7b
jmp near ptr loc_7caf39
loc_7cad60:
movss xmm0, dword ptr [edi]
mov eax, dword ptr [esi]
shufps xmm0, xmm0, 0
mov edx, dword ptr [ebx + 014h]
and eax, 0FFh
db 0Fh,029h,045h,0F0h ; movaps xmmword ptr [ebp - 0x10], xmm0
shl eax, 6
add edx, eax
db 0Fh,028h,02h ; movaps xmm0, xmmword ptr [edx]
db 0Fh,028h,04Ah,010h ; movaps xmm1, xmmword ptr [edx + 0x10]
db 0Fh,028h,052h,020h ; movaps xmm2, xmmword ptr [edx + 0x20]
db 0Fh,028h,05Ah,030h ; movaps xmm3, xmmword ptr [edx + 0x30]
db 0Fh,059h,045h,0F0h ; mulps xmm0, xmmword ptr [ebp - 0x10]
db 0Fh,059h,04Dh,0F0h ; mulps xmm1, xmmword ptr [ebp - 0x10]
db 0Fh,059h,055h,0F0h ; mulps xmm2, xmmword ptr [ebp - 0x10]
db 0Fh,059h,05Dh,0F0h ; mulps xmm3, xmmword ptr [ebp - 0x10]
movss xmm4, dword ptr [edi + 4]
mov eax, dword ptr [esi]
shufps xmm4, xmm4, 0
and eax, 0FF00h
db 0Fh,029h,065h,0F0h ; movaps xmmword ptr [ebp - 0x10], xmm4
mov edx, dword ptr [ebx + 014h]
shr eax, 2
add edx, eax
db 0Fh,028h,022h ; movaps xmm4, xmmword ptr [edx]
db 0Fh,028h,06Ah,010h ; movaps xmm5, xmmword ptr [edx + 0x10]
db 0Fh,028h,072h,020h ; movaps xmm6, xmmword ptr [edx + 0x20]
db 0Fh,028h,07Ah,030h ; movaps xmm7, xmmword ptr [edx + 0x30]
db 0Fh,059h,065h,0F0h ; mulps xmm4, xmmword ptr [ebp - 0x10]
db 0Fh,059h,06Dh,0F0h ; mulps xmm5, xmmword ptr [ebp - 0x10]
db 0Fh,059h,075h,0F0h ; mulps xmm6, xmmword ptr [ebp - 0x10]
db 0Fh,059h,07Dh,0F0h ; mulps xmm7, xmmword ptr [ebp - 0x10]
addps xmm4, xmm0
addps xmm5, xmm1
addps xmm6, xmm2
addps xmm7, xmm3
movss xmm0, dword ptr [edi + 8]
ucomiss xmm0, dword ptr ds:[unk_882de8]
jbe near ptr loc_7cae85
shufps xmm0, xmm0, 0
mov eax, dword ptr [esi]
db 0Fh,029h,045h,0F0h ; movaps xmmword ptr [ebp - 0x10], xmm0
and eax, 0FF0000h
mov edx, dword ptr [ebx + 014h]
shr eax, 0Ah
add edx, eax
db 0Fh,028h,02h ; movaps xmm0, xmmword ptr [edx]
db 0Fh,028h,04Ah,010h ; movaps xmm1, xmmword ptr [edx + 0x10]
db 0Fh,028h,052h,020h ; movaps xmm2, xmmword ptr [edx + 0x20]
db 0Fh,028h,05Ah,030h ; movaps xmm3, xmmword ptr [edx + 0x30]
db 0Fh,059h,045h,0F0h ; mulps xmm0, xmmword ptr [ebp - 0x10]
db 0Fh,059h,04Dh,0F0h ; mulps xmm1, xmmword ptr [ebp - 0x10]
db 0Fh,059h,055h,0F0h ; mulps xmm2, xmmword ptr [ebp - 0x10]
db 0Fh,059h,05Dh,0F0h ; mulps xmm3, xmmword ptr [ebp - 0x10]
addps xmm4, xmm0
addps xmm5, xmm1
addps xmm6, xmm2
addps xmm7, xmm3
movss xmm0, dword ptr [edi + 0Ch]
ucomiss xmm0, dword ptr ds:[unk_882de8]
jbe short loc_7cae85
shufps xmm0, xmm0, 0
mov eax, dword ptr [esi]
db 0Fh,029h,045h,0F0h ; movaps xmmword ptr [ebp - 0x10], xmm0
and eax, 0FF000000h
mov edx, dword ptr [ebx + 014h]
shr eax, 012h
add edx, eax
db 0Fh,028h,02h ; movaps xmm0, xmmword ptr [edx]
db 0Fh,028h,04Ah,010h ; movaps xmm1, xmmword ptr [edx + 0x10]
db 0Fh,028h,052h,020h ; movaps xmm2, xmmword ptr [edx + 0x20]
db 0Fh,028h,05Ah,030h ; movaps xmm3, xmmword ptr [edx + 0x30]
db 0Fh,059h,045h,0F0h ; mulps xmm0, xmmword ptr [ebp - 0x10]
db 0Fh,059h,04Dh,0F0h ; mulps xmm1, xmmword ptr [ebp - 0x10]
db 0Fh,059h,055h,0F0h ; mulps xmm2, xmmword ptr [ebp - 0x10]
db 0Fh,059h,05Dh,0F0h ; mulps xmm3, xmmword ptr [ebp - 0x10]
addps xmm4, xmm0
addps xmm5, xmm1
addps xmm6, xmm2
addps xmm7, xmm3
loc_7cae85:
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
je short loc_7caf2c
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
loc_7caf2c:
add edi, 010h
add esi, 4
dec ecx
jne near ptr loc_7cac7b
loc_7caf39:
pop edi
pop esi
mov esp, ebp
pop ebp
mov esp, ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
