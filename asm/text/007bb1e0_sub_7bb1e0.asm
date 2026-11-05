.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c183c:near
extern unk_8de540:byte
public sub_7bb1e0
public loc_7bb220
public loc_7bb259
public loc_7bb361
public loc_7bb4af
public loc_7bb4d7
.text segment byte public use32 'CODE'
sub_7bb1e0:
sub esp, 010Ch
mov dword ptr [esp + 0100h], ebp
mov dword ptr [esp + 0104h], esi
mov dword ptr [esp + 0108h], edi
mov ebp, esp
and esp, 0FFFFFFF0h
mov ecx, dword ptr [ebp + 0124h]
mov eax, dword ptr [ebp + 0110h]
mov edx, dword ptr [ebp + 0120h]
cmp ecx, 4
jge short loc_7bb259
mov esi, dword ptr [ebp + 0118h]
cmp ecx, 0
loc_7bb220:
je near ptr loc_7bb4d7
sub esp, 0Ch
mov dword ptr [esp], eax
mov dword ptr [esp + 4], esi
mov dword ptr [esp + 8], edx
call near ptr sub_7c183c
add eax, dword ptr [ebp + 0114h]
mov esi, dword ptr [ebp + 0118h]
add esi, dword ptr [ebp + 011Ch]
mov dword ptr [ebp + 0118h], esi
dec dword ptr [ebp + 0124h]
jmp short loc_7bb220
loc_7bb259:
movss xmm0, dword ptr [edx]
movss xmm1, dword ptr [edx + 4]
movss xmm2, dword ptr [edx + 8]
movss xmm3, dword ptr [edx + 0Ch]
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 0
shufps xmm2, xmm2, 0
shufps xmm3, xmm3, 0
movss xmm4, dword ptr [edx + 010h]
movss xmm5, dword ptr [edx + 014h]
movss xmm6, dword ptr [edx + 018h]
movss xmm7, dword ptr [edx + 01Ch]
shufps xmm4, xmm4, 0
shufps xmm5, xmm5, 0
shufps xmm6, xmm6, 0
shufps xmm7, xmm7, 0
db 0Fh,029h,04h,024h ; movaps xmmword ptr [esp], xmm0
db 0Fh,029h,04Ch,024h,010h ; movaps xmmword ptr [esp + 0x10], xmm1
db 0Fh,029h,054h,024h,020h ; movaps xmmword ptr [esp + 0x20], xmm2
db 0Fh,029h,05Ch,024h,030h ; movaps xmmword ptr [esp + 0x30], xmm3
db 0Fh,029h,064h,024h,040h ; movaps xmmword ptr [esp + 0x40], xmm4
db 0Fh,029h,06Ch,024h,050h ; movaps xmmword ptr [esp + 0x50], xmm5
db 0Fh,029h,074h,024h,060h ; movaps xmmword ptr [esp + 0x60], xmm6
db 0Fh,029h,07Ch,024h,070h ; movaps xmmword ptr [esp + 0x70], xmm7
movss xmm0, dword ptr [edx + 020h]
movss xmm1, dword ptr [edx + 024h]
movss xmm2, dword ptr [edx + 028h]
movss xmm3, dword ptr [edx + 02Ch]
shufps xmm0, xmm0, 0
shufps xmm1, xmm1, 0
shufps xmm2, xmm2, 0
shufps xmm3, xmm3, 0
movss xmm4, dword ptr [edx + 030h]
movss xmm5, dword ptr [edx + 034h]
movss xmm6, dword ptr [edx + 038h]
movss xmm7, dword ptr [edx + 03Ch]
shufps xmm4, xmm4, 0
shufps xmm5, xmm5, 0
shufps xmm6, xmm6, 0
shufps xmm7, xmm7, 0
db 0Fh,029h,084h,024h,080h,00h,00h,00h ; movaps xmmword ptr [esp + 0x80], xmm0
db 0Fh,029h,08Ch,024h,090h,00h,00h,00h ; movaps xmmword ptr [esp + 0x90], xmm1
db 0Fh,029h,094h,024h,0A0h,00h,00h,00h ; movaps xmmword ptr [esp + 0xa0], xmm2
db 0Fh,029h,09Ch,024h,0B0h,00h,00h,00h ; movaps xmmword ptr [esp + 0xb0], xmm3
db 0Fh,029h,0A4h,024h,0C0h,00h,00h,00h ; movaps xmmword ptr [esp + 0xc0], xmm4
db 0Fh,029h,0ACh,024h,0D0h,00h,00h,00h ; movaps xmmword ptr [esp + 0xd0], xmm5
db 0Fh,029h,0B4h,024h,0E0h,00h,00h,00h ; movaps xmmword ptr [esp + 0xe0], xmm6
db 0Fh,029h,0BCh,024h,0F0h,00h,00h,00h ; movaps xmmword ptr [esp + 0xf0], xmm7
mov edx, dword ptr [ebp + 0118h]
mov esi, dword ptr [ebp + 011Ch]
mov edi, dword ptr [ebp + 0114h]
loc_7bb361:
cmp ecx, 4
jl near ptr loc_7bb4af
movlps xmm0, qword ptr [edx]
movlps xmm1, qword ptr [esi + edx*1]
movss xmm2, dword ptr [edx + 8]
movss xmm3, dword ptr [esi + edx*1 + 8]
lea edx, [edx + esi*2]
unpcklps xmm0, xmm1
unpcklps xmm2, xmm3
movlps xmm4, qword ptr [edx]
movlps xmm5, qword ptr [esi + edx*1]
movss xmm6, dword ptr [edx + 8]
movss xmm7, dword ptr [esi + edx*1 + 8]
unpcklps xmm4, xmm5
unpcklps xmm6, xmm7
movaps xmm1, xmm0
movlhps xmm2, xmm6
movlhps xmm0, xmm4
movhlps xmm4, xmm1
lea edx, [edx + esi*2]
movaps xmm1, xmm0
movaps xmm3, xmm0
movaps xmm5, xmm0
db 0Fh,059h,04h,024h ; mulps xmm0, xmmword ptr [esp]
db 0Fh,059h,04Ch,024h,010h ; mulps xmm1, xmmword ptr [esp + 0x10]
db 0Fh,059h,05Ch,024h,020h ; mulps xmm3, xmmword ptr [esp + 0x20]
db 0Fh,059h,06Ch,024h,030h ; mulps xmm5, xmmword ptr [esp + 0x30]
movaps xmm6, xmm4
movaps xmm7, xmm4
db 0Fh,059h,064h,024h,040h ; mulps xmm4, xmmword ptr [esp + 0x40]
db 0Fh,059h,074h,024h,050h ; mulps xmm6, xmmword ptr [esp + 0x50]
addps xmm0, xmm4
addps xmm1, xmm6
movaps xmm6, xmm7
db 0Fh,059h,074h,024h,060h ; mulps xmm6, xmmword ptr [esp + 0x60]
db 0Fh,059h,07Ch,024h,070h ; mulps xmm7, xmmword ptr [esp + 0x70]
addps xmm3, xmm6
addps xmm5, xmm7
movaps xmm4, xmm2
movaps xmm6, xmm2
movaps xmm7, xmm2
db 0Fh,059h,094h,024h,080h,00h,00h,00h ; mulps xmm2, xmmword ptr [esp + 0x80]
db 0Fh,059h,0A4h,024h,090h,00h,00h,00h ; mulps xmm4, xmmword ptr [esp + 0x90]
db 0Fh,059h,0B4h,024h,0A0h,00h,00h,00h ; mulps xmm6, xmmword ptr [esp + 0xa0]
db 0Fh,059h,0BCh,024h,0B0h,00h,00h,00h ; mulps xmm7, xmmword ptr [esp + 0xb0]
addps xmm0, xmm2
addps xmm1, xmm4
addps xmm3, xmm6
addps xmm5, xmm7
db 0Fh,028h,015h ; movaps xmm2, xmmword ptr [0x8de540]
dd offset unk_8de540
db 0Fh,058h,084h,024h,0C0h,00h,00h,00h ; addps xmm0, xmmword ptr [esp + 0xc0]
db 0Fh,058h,08Ch,024h,0D0h,00h,00h,00h ; addps xmm1, xmmword ptr [esp + 0xd0]
db 0Fh,058h,09Ch,024h,0E0h,00h,00h,00h ; addps xmm3, xmmword ptr [esp + 0xe0]
db 0Fh,058h,0ACh,024h,0F0h,00h,00h,00h ; addps xmm5, xmmword ptr [esp + 0xf0]
rcpps xmm4, xmm5
mulps xmm5, xmm4
subps xmm2, xmm5
mulps xmm4, xmm2
mulps xmm0, xmm4
mulps xmm1, xmm4
mulps xmm3, xmm4
movaps xmm2, xmm0
unpcklps xmm0, xmm1
unpckhps xmm2, xmm1
movlps qword ptr [eax], xmm0
movss dword ptr [eax + 8], xmm3
shufps xmm3, xmm3, 0F9h
movhlps xmm0, xmm0
movlps qword ptr [edi + eax*1], xmm0
movss dword ptr [edi + eax*1 + 8], xmm3
shufps xmm3, xmm3, 0F9h
lea eax, [eax + edi*2]
movlps qword ptr [eax], xmm2
movss dword ptr [eax + 8], xmm3
shufps xmm3, xmm3, 0F9h
movhlps xmm2, xmm2
movlps qword ptr [edi + eax*1], xmm2
movss dword ptr [edi + eax*1 + 8], xmm3
lea eax, [eax + edi*2]
sub ecx, 4
jmp near ptr loc_7bb361
loc_7bb4af:
cmp ecx, 0
je short loc_7bb4d7
sub ecx, 4
imul edi, ecx
imul esi, ecx
add edx, esi
add eax, edi
mov ecx, 4
mov esi, dword ptr [ebp + 011Ch]
mov edi, dword ptr [ebp + 0114h]
jmp near ptr loc_7bb361
loc_7bb4d7:
mov eax, dword ptr [ebp + 0110h]
mov esp, ebp
mov ebp, dword ptr [esp + 0100h]
mov esi, dword ptr [esp + 0104h]
mov edi, dword ptr [esp + 0108h]
add esp, 010Ch
ret 018h
db 08Dh,049h,00h ; lea ecx, [ecx]
.text ends
end
