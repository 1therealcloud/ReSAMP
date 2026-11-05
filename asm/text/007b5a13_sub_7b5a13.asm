.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b528f:near
extern sub_7b693a:near
public sub_7b5a13
public loc_7b5a74
public loc_7b5c20
public loc_7b5c23
public loc_7b5c2f
public loc_7b5c44
.text segment byte public use32 'CODE'
sub_7b5a13:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 0134h
mov eax, dword ptr [ebp + 01Ch]
push ebx
mov ebx, dword ptr [ebp + 014h]
push esi
push edi
mov edi, dword ptr [ebp + 8]
push 0Ch
mov edx, eax
and edx, 0FFFFFFFCh
pop ecx
cmp ecx, eax
sbb esi, esi
and esi, edx
sub eax, esi
shr esi, 2
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 018h], edi
je near ptr loc_7b5c20
push dword ptr [ebp + 018h]
lea ecx, [esp + 044h]
call near ptr sub_7b528f
test esi, esi
mov eax, dword ptr [ebp + 0Ch]
jbe near ptr loc_7b5c20
db 0Fh,028h,05Ch,024h,030h ; movaps xmm3, xmmword ptr [esp + 0x30]
db 0Fh,028h,064h,024h,030h ; movaps xmm4, xmmword ptr [esp + 0x30]
mov dword ptr [esp + 014h], esi
mov esi, dword ptr [ebp + 010h]
loc_7b5a74:
movlps xmm3, qword ptr [esi]
lea ecx, [esi + ebx*1]
movhps xmm3, qword ptr [ecx]
movaps xmm0, xmm3
movaps xmm1, xmm3
lea edx, [esi + ebx*2]
movlps xmm4, qword ptr [edx]
movaps xmm2, xmm4
lea ecx, [ebx + ebx*2]
add ecx, esi
movhps xmm2, qword ptr [ecx]
shufps xmm0, xmm2, 088h
shufps xmm1, xmm2, 0DDh
lea edx, [esi + 080h]
movlps xmm3, qword ptr [edx]
lea ecx, [ebx + esi*1 + 8]
movhps xmm3, qword ptr [ecx]
lea ecx, [ebx + ebx*2]
lea edx, [esi + ebx*2 + 8]
movlps xmm2, qword ptr [edx]
movaps xmm4, xmm2
movaps xmm2, xmm3
lea ecx, [ecx + esi*1 + 8]
movhps xmm4, qword ptr [ecx]
shufps xmm3, xmm4, 0DDh
shufps xmm2, xmm4, 088h
db 0Fh,029h,05Ch,024h,020h ; movaps xmmword ptr [esp + 0x20], xmm3
db 0Fh,028h,05Ch,024h,020h ; movaps xmm3, xmmword ptr [esp + 0x20]
db 0Fh,059h,09Ch,024h,00h,01h,00h,00h ; mulps xmm3, xmmword ptr [esp + 0x100]
movaps xmm6, xmm0
db 0Fh,059h,074h,024h,040h ; mulps xmm6, xmmword ptr [esp + 0x40]
movaps xmm4, xmm3
movaps xmm3, xmm2
db 0Fh,059h,09Ch,024h,0C0h,00h,00h,00h ; mulps xmm3, xmmword ptr [esp + 0xc0]
movaps xmm5, xmm1
db 0Fh,059h,0ACh,024h,080h,00h,00h,00h ; mulps xmm5, xmmword ptr [esp + 0x80]
addps xmm6, xmm5
movaps xmm5, xmm6
addps xmm5, xmm3
movaps xmm3, xmm5
addps xmm3, xmm4
db 0Fh,028h,064h,024h,020h ; movaps xmm4, xmmword ptr [esp + 0x20]
db 0Fh,059h,0A4h,024h,010h,01h,00h,00h ; mulps xmm4, xmmword ptr [esp + 0x110]
movaps xmm5, xmm4
movaps xmm7, xmm0
db 0Fh,059h,07Ch,024h,050h ; mulps xmm7, xmmword ptr [esp + 0x50]
movaps xmm4, xmm2
db 0Fh,059h,0A4h,024h,0D0h,00h,00h,00h ; mulps xmm4, xmmword ptr [esp + 0xd0]
movaps xmm6, xmm1
db 0Fh,059h,0B4h,024h,090h,00h,00h,00h ; mulps xmm6, xmmword ptr [esp + 0x90]
addps xmm7, xmm6
movaps xmm6, xmm7
addps xmm6, xmm4
movaps xmm4, xmm6
addps xmm4, xmm5
db 0Fh,029h,064h,024h,030h ; movaps xmmword ptr [esp + 0x30], xmm4
db 0Fh,028h,064h,024h,020h ; movaps xmm4, xmmword ptr [esp + 0x20]
db 0Fh,059h,0A4h,024h,020h,01h,00h,00h ; mulps xmm4, xmmword ptr [esp + 0x120]
movaps xmm7, xmm0
db 0Fh,059h,07Ch,024h,060h ; mulps xmm7, xmmword ptr [esp + 0x60]
db 0Fh,059h,044h,024h,070h ; mulps xmm0, xmmword ptr [esp + 0x70]
movaps xmm5, xmm4
movaps xmm4, xmm2
db 0Fh,059h,0A4h,024h,0E0h,00h,00h,00h ; mulps xmm4, xmmword ptr [esp + 0xe0]
db 0Fh,059h,094h,024h,0F0h,00h,00h,00h ; mulps xmm2, xmmword ptr [esp + 0xf0]
movaps xmm6, xmm1
db 0Fh,059h,0B4h,024h,0A0h,00h,00h,00h ; mulps xmm6, xmmword ptr [esp + 0xa0]
db 0Fh,059h,08Ch,024h,0B0h,00h,00h,00h ; mulps xmm1, xmmword ptr [esp + 0xb0]
addps xmm7, xmm6
movaps xmm6, xmm7
addps xmm6, xmm4
addps xmm0, xmm1
addps xmm0, xmm2
movaps xmm4, xmm6
addps xmm4, xmm5
db 0Fh,028h,06Ch,024h,020h ; movaps xmm5, xmmword ptr [esp + 0x20]
db 0Fh,059h,0ACh,024h,030h,01h,00h,00h ; mulps xmm5, xmmword ptr [esp + 0x130]
movaps xmm2, xmm0
movaps xmm0, xmm3
db 0Fh,014h,044h,024h,030h ; unpcklps xmm0, xmmword ptr [esp + 0x30]
addps xmm2, xmm5
db 0Fh,015h,05Ch,024h,030h ; unpckhps xmm3, xmmword ptr [esp + 0x30]
movlps qword ptr [edi], xmm0
lea ecx, [edi + 080h]
movaps xmm1, xmm4
unpcklps xmm1, xmm2
movlps qword ptr [ecx], xmm1
lea ecx, [edi + eax*1]
movhps qword ptr [ecx], xmm0
lea ecx, [eax + edi*1 + 8]
movhps qword ptr [ecx], xmm1
lea ecx, [edi + eax*2]
movlps qword ptr [ecx], xmm3
lea ecx, [edi + eax*2 + 8]
unpckhps xmm4, xmm2
movlps qword ptr [ecx], xmm4
lea ecx, [eax + eax*2]
lea edx, [ecx + edi*1]
lea ecx, [ecx + edi*1 + 8]
movhps qword ptr [edx], xmm3
movhps qword ptr [ecx], xmm4
mov ecx, ebx
shl ecx, 2
add esi, ecx
mov ecx, eax
shl ecx, 2
add edi, ecx
dec dword ptr [esp + 014h]
jne near ptr loc_7b5a74
jmp short loc_7b5c23
loc_7b5c20:
mov esi, dword ptr [ebp + 010h]
loc_7b5c23:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jbe short loc_7b5c44
mov dword ptr [esp + 014h], eax
loc_7b5c2f:
push dword ptr [ebp + 018h]
push esi
push edi
call near ptr sub_7b693a
add edi, dword ptr [ebp + 0Ch]
add esi, ebx
dec dword ptr [esp + 014h]
jne short loc_7b5c2f
loc_7b5c44:
mov eax, dword ptr [esp + 018h]
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 018h
.text ends
end
