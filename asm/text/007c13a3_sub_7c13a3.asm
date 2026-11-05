.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c0e87:near
extern sub_7c11ed:near
public sub_7c13a3
public loc_7c13c4
public loc_7c13da
public loc_7c13e6
public loc_7c13fe
public loc_7c1419
public loc_7c15c1
.text segment byte public use32 'CODE'
sub_7c13a3:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 0134h
cmp dword ptr [ebp + 01Ch], 4
push ebx
push esi
push edi
jae short loc_7c13e6
cmp dword ptr [ebp + 01Ch], 0
mov esi, dword ptr [ebp + 8]
jbe short loc_7c13da
mov edi, dword ptr [ebp + 01Ch]
loc_7c13c4:
push dword ptr [ebp + 018h]
push dword ptr [ebp + 010h]
push esi
call near ptr sub_7c0e87
add dword ptr [ebp + 010h], 0Ch
add esi, 010h
dec edi
jne short loc_7c13c4
loc_7c13da:
mov eax, dword ptr [ebp + 8]
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 018h
loc_7c13e6:
push dword ptr [ebp + 018h]
mov edi, dword ptr [ebp + 8]
mov esi, dword ptr [ebp + 010h]
lea ecx, [esp + 044h]
call near ptr sub_7c11ed
mov eax, dword ptr [ebp + 014h]
mov ecx, dword ptr [ebp + 0Ch]
loc_7c13fe:
cmp dword ptr [ebp + 01Ch], 3
jbe near ptr loc_7c15c1
mov ebx, dword ptr [ebp + 01Ch]
add ebx, -4
shr ebx, 2
inc ebx
lea edx, [eax + eax*2]
mov dword ptr [esp + 0Ch], ebx
loc_7c1419:
movss xmm0, dword ptr [edx + esi*1]
movss dword ptr [esp + 03Ch], xmm0
movss xmm0, dword ptr [esi + eax*2]
movss dword ptr [esp + 038h], xmm0
movss xmm0, dword ptr [esi + eax*1]
movss dword ptr [esp + 034h], xmm0
movss xmm0, dword ptr [esi]
movss dword ptr [esp + 030h], xmm0
movss xmm0, dword ptr [edx + esi*1 + 4]
db 0Fh,028h,054h,024h,030h ; movaps xmm2, xmmword ptr [esp + 0x30]
movss dword ptr [esp + 01Ch], xmm0
movss xmm0, dword ptr [esi + eax*2 + 4]
movss dword ptr [esp + 018h], xmm0
movss xmm0, dword ptr [eax + esi*1 + 4]
movss dword ptr [esp + 014h], xmm0
movss xmm0, dword ptr [esi + 4]
movss dword ptr [esp + 010h], xmm0
movss xmm0, dword ptr [edx + esi*1 + 8]
db 0Fh,028h,05Ch,024h,010h ; movaps xmm3, xmmword ptr [esp + 0x10]
movss dword ptr [esp + 02Ch], xmm0
movss xmm0, dword ptr [esi + eax*2 + 8]
movss dword ptr [esp + 028h], xmm0
movss xmm0, dword ptr [eax + esi*1 + 8]
movss dword ptr [esp + 024h], xmm0
movss xmm0, dword ptr [esi + 8]
movss dword ptr [esp + 020h], xmm0
db 0Fh,028h,064h,024h,020h ; movaps xmm4, xmmword ptr [esp + 0x20]
movaps xmm5, xmm2
db 0Fh,059h,06Ch,024h,040h ; mulps xmm5, xmmword ptr [esp + 0x40]
movaps xmm1, xmm3
db 0Fh,059h,08Ch,024h,080h,00h,00h,00h ; mulps xmm1, xmmword ptr [esp + 0x80]
addps xmm5, xmm1
movaps xmm1, xmm5
movaps xmm6, xmm2
db 0Fh,059h,074h,024h,050h ; mulps xmm6, xmmword ptr [esp + 0x50]
movaps xmm0, xmm4
db 0Fh,059h,084h,024h,0C0h,00h,00h,00h ; mulps xmm0, xmmword ptr [esp + 0xc0]
addps xmm1, xmm0
movaps xmm0, xmm1
db 0Fh,058h,084h,024h,00h,01h,00h,00h ; addps xmm0, xmmword ptr [esp + 0x100]
movaps xmm5, xmm3
db 0Fh,059h,0ACh,024h,090h,00h,00h,00h ; mulps xmm5, xmmword ptr [esp + 0x90]
addps xmm6, xmm5
movaps xmm5, xmm6
movaps xmm7, xmm2
db 0Fh,059h,054h,024h,070h ; mulps xmm2, xmmword ptr [esp + 0x70]
db 0Fh,059h,07Ch,024h,060h ; mulps xmm7, xmmword ptr [esp + 0x60]
movaps xmm1, xmm4
db 0Fh,059h,08Ch,024h,0D0h,00h,00h,00h ; mulps xmm1, xmmword ptr [esp + 0xd0]
addps xmm5, xmm1
db 0Fh,058h,0ACh,024h,010h,01h,00h,00h ; addps xmm5, xmmword ptr [esp + 0x110]
movaps xmm6, xmm3
db 0Fh,059h,0B4h,024h,0A0h,00h,00h,00h ; mulps xmm6, xmmword ptr [esp + 0xa0]
db 0Fh,059h,09Ch,024h,0B0h,00h,00h,00h ; mulps xmm3, xmmword ptr [esp + 0xb0]
movaps xmm1, xmm4
db 0Fh,059h,08Ch,024h,0E0h,00h,00h,00h ; mulps xmm1, xmmword ptr [esp + 0xe0]
db 0Fh,059h,0A4h,024h,0F0h,00h,00h,00h ; mulps xmm4, xmmword ptr [esp + 0xf0]
addps xmm2, xmm3
addps xmm7, xmm6
addps xmm2, xmm4
db 0Fh,058h,094h,024h,030h,01h,00h,00h ; addps xmm2, xmmword ptr [esp + 0x130]
movaps xmm6, xmm7
addps xmm6, xmm1
movaps xmm1, xmm6
db 0Fh,058h,08Ch,024h,020h,01h,00h,00h ; addps xmm1, xmmword ptr [esp + 0x120]
movaps xmm3, xmm0
movaps xmm4, xmm1
unpcklps xmm1, xmm2
unpckhps xmm4, xmm2
unpcklps xmm0, xmm5
movaps xmm2, xmm4
movaps xmm6, xmm0
unpckhps xmm3, xmm5
movlhps xmm0, xmm1
movaps xmm4, xmm3
lea ebx, [edi + ecx*1]
movhlps xmm1, xmm6
movlhps xmm3, xmm2
db 0Fh,011h,07h ; movups xmmword ptr [edi], xmm0
movhlps xmm2, xmm4
db 0Fh,011h,0Bh ; movups xmmword ptr [ebx], xmm1
sub dword ptr [ebp + 01Ch], 4
lea ebx, [edi + ecx*2]
db 0Fh,011h,01Bh ; movups xmmword ptr [ebx], xmm3
lea ebx, [ecx + ecx*2]
add ebx, edi
db 0Fh,011h,013h ; movups xmmword ptr [ebx], xmm2
mov ebx, ecx
shl ebx, 2
add edi, ebx
mov ebx, eax
shl ebx, 2
add esi, ebx
dec dword ptr [esp + 0Ch]
jne near ptr loc_7c1419
loc_7c15c1:
push 4
pop edx
sub edx, dword ptr [ebp + 01Ch]
cmp edx, 4
jae near ptr loc_7c13da
mov ebx, ecx
imul ebx, edx
sub edi, ebx
mov ebx, eax
imul ebx, edx
sub esi, ebx
mov dword ptr [ebp + 01Ch], 4
jmp near ptr loc_7c13fe
.text ends
end
