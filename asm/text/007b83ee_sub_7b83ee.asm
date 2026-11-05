.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b528f:near
extern sub_7b9c9a:near
public sub_7b83ee
public loc_7b8452
public loc_7b85c3
public loc_7b85c6
public loc_7b85d2
public loc_7b85e7
.text segment byte public use32 'CODE'
sub_7b83ee:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 0124h
mov eax, dword ptr [ebp + 01Ch]
push ebx
mov ebx, dword ptr [ebp + 014h]
push esi
push edi
mov edi, dword ptr [ebp + 8]
push 0Ah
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
je near ptr loc_7b85c3
push dword ptr [ebp + 018h]
lea ecx, [esp + 034h]
call near ptr sub_7b528f
test esi, esi
mov eax, dword ptr [ebp + 0Ch]
lea ecx, [ebx + ebx*2]
jbe near ptr loc_7b85c3
db 0Fh,028h,054h,024h,020h ; movaps xmm2, xmmword ptr [esp + 0x20]
db 0Fh,028h,05Ch,024h,020h ; movaps xmm3, xmmword ptr [esp + 0x20]
mov dword ptr [esp + 014h], esi
mov esi, dword ptr [ebp + 010h]
loc_7b8452:
movlps xmm2, qword ptr [esi]
movaps xmm1, xmm2
lea edx, [esi + ebx*1]
movhps xmm1, qword ptr [edx]
movaps xmm0, xmm1
lea edx, [esi + ebx*2]
movlps xmm3, qword ptr [edx]
movaps xmm2, xmm3
add ecx, esi
movhps xmm2, qword ptr [ecx]
shufps xmm1, xmm2, 0DDh
shufps xmm0, xmm2, 088h
movaps xmm4, xmm1
lea ecx, [ebx + ebx*2]
lea edx, [ecx + esi*1 + 8]
movss xmm1, dword ptr [edx]
lea edx, [esi + ebx*2 + 8]
movss xmm2, dword ptr [edx]
movlhps xmm2, xmm1
lea edx, [ebx + esi*1 + 8]
movss xmm1, dword ptr [edx]
lea edx, [esi + 060h]
movss xmm3, dword ptr [edx]
movlhps xmm3, xmm1
movaps xmm1, xmm3
shufps xmm1, xmm2, 088h
movaps xmm3, xmm4
db 0Fh,059h,05Ch,024h,070h ; mulps xmm3, xmmword ptr [esp + 0x70]
movaps xmm5, xmm0
db 0Fh,059h,06Ch,024h,030h ; mulps xmm5, xmmword ptr [esp + 0x30]
addps xmm5, xmm3
movaps xmm3, xmm5
movaps xmm2, xmm1
db 0Fh,059h,094h,024h,0B0h,00h,00h,00h ; mulps xmm2, xmmword ptr [esp + 0xb0]
addps xmm3, xmm2
movaps xmm2, xmm3
db 0Fh,058h,094h,024h,0F0h,00h,00h,00h ; addps xmm2, xmmword ptr [esp + 0xf0]
movaps xmm5, xmm4
db 0Fh,059h,0ACh,024h,080h,00h,00h,00h ; mulps xmm5, xmmword ptr [esp + 0x80]
movaps xmm6, xmm0
db 0Fh,059h,074h,024h,040h ; mulps xmm6, xmmword ptr [esp + 0x40]
addps xmm6, xmm5
movaps xmm5, xmm6
movaps xmm3, xmm1
db 0Fh,059h,09Ch,024h,0C0h,00h,00h,00h ; mulps xmm3, xmmword ptr [esp + 0xc0]
addps xmm5, xmm3
db 0Fh,058h,0ACh,024h,00h,01h,00h,00h ; addps xmm5, xmmword ptr [esp + 0x100]
movaps xmm6, xmm4
db 0Fh,059h,0B4h,024h,090h,00h,00h,00h ; mulps xmm6, xmmword ptr [esp + 0x90]
db 0Fh,059h,0A4h,024h,0A0h,00h,00h,00h ; mulps xmm4, xmmword ptr [esp + 0xa0]
movaps xmm7, xmm0
db 0Fh,059h,07Ch,024h,050h ; mulps xmm7, xmmword ptr [esp + 0x50]
db 0Fh,059h,044h,024h,060h ; mulps xmm0, xmmword ptr [esp + 0x60]
movaps xmm3, xmm1
db 0Fh,059h,09Ch,024h,0D0h,00h,00h,00h ; mulps xmm3, xmmword ptr [esp + 0xd0]
db 0Fh,059h,08Ch,024h,0E0h,00h,00h,00h ; mulps xmm1, xmmword ptr [esp + 0xe0]
addps xmm0, xmm4
addps xmm7, xmm6
movaps xmm6, xmm7
addps xmm6, xmm3
movaps xmm4, xmm0
addps xmm4, xmm1
db 0Fh,058h,0A4h,024h,020h,01h,00h,00h ; addps xmm4, xmmword ptr [esp + 0x120]
movaps xmm3, xmm6
db 0Fh,058h,09Ch,024h,010h,01h,00h,00h ; addps xmm3, xmmword ptr [esp + 0x110]
movaps xmm0, xmm2
unpcklps xmm0, xmm5
movlps qword ptr [edi], xmm0
movaps xmm1, xmm3
lea edx, [edi + 080h]
unpcklps xmm1, xmm4
movlps qword ptr [edx], xmm1
lea edx, [edi + eax*1]
movhps qword ptr [edx], xmm0
lea edx, [eax + edi*1 + 8]
movhps qword ptr [edx], xmm1
lea edx, [edi + eax*2]
unpckhps xmm2, xmm5
movlps qword ptr [edx], xmm2
unpckhps xmm3, xmm4
lea edx, [edi + eax*2 + 8]
movlps qword ptr [edx], xmm3
lea edx, [eax + eax*2]
add edx, edi
movhps qword ptr [edx], xmm2
lea edx, [eax + eax*2]
lea edx, [edx + edi*1 + 8]
movhps qword ptr [edx], xmm3
mov edx, ebx
shl edx, 2
add esi, edx
mov edx, eax
shl edx, 2
add edi, edx
dec dword ptr [esp + 014h]
jne near ptr loc_7b8452
jmp short loc_7b85c6
loc_7b85c3:
mov esi, dword ptr [ebp + 010h]
loc_7b85c6:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jbe short loc_7b85e7
mov dword ptr [esp + 014h], eax
loc_7b85d2:
push dword ptr [ebp + 018h]
push esi
push edi
call near ptr sub_7b9c9a
add edi, dword ptr [ebp + 0Ch]
add esi, ebx
dec dword ptr [esp + 014h]
jne short loc_7b85d2
loc_7b85e7:
mov eax, dword ptr [esp + 018h]
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 018h
.text ends
end
