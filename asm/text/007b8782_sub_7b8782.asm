.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXVec2TransformCoord@12:near
extern sub_7b528f:near
public sub_7b8782
public loc_7b87e3
public loc_7b88b7
public loc_7b88ba
public loc_7b88c6
public loc_7b88db
.text segment byte public use32 'CODE'
sub_7b8782:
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
je near ptr loc_7b88b7
push dword ptr [ebp + 018h]
lea ecx, [esp + 034h]
call near ptr sub_7b528f
test esi, esi
mov eax, dword ptr [ebp + 0Ch]
jbe near ptr loc_7b88b7
db 0Fh,028h,04Ch,024h,020h ; movaps xmm1, xmmword ptr [esp + 0x20]
db 0Fh,028h,064h,024h,020h ; movaps xmm4, xmmword ptr [esp + 0x20]
mov dword ptr [esp + 014h], esi
mov esi, dword ptr [ebp + 010h]
loc_7b87e3:
movlps xmm1, qword ptr [esi]
lea ecx, [esi + ebx*1]
movhps xmm1, qword ptr [ecx]
movaps xmm0, xmm1
lea ecx, [ebx + ebx*2]
add ecx, esi
lea edx, [esi + ebx*2]
movlps xmm4, qword ptr [edx]
movhps xmm4, qword ptr [ecx]
shufps xmm1, xmm4, 0DDh
movaps xmm2, xmm1
db 0Fh,059h,08Ch,024h,0A0h,00h,00h,00h ; mulps xmm1, xmmword ptr [esp + 0xa0]
shufps xmm0, xmm4, 088h
movaps xmm3, xmm0
db 0Fh,059h,05Ch,024h,060h ; mulps xmm3, xmmword ptr [esp + 0x60]
addps xmm3, xmm1
movaps xmm1, xmm3
db 0Fh,058h,08Ch,024h,020h,01h,00h,00h ; addps xmm1, xmmword ptr [esp + 0x120]
rcpps xmm3, xmm1
movaps xmm5, xmm3
mulps xmm5, xmm1
mulps xmm5, xmm3
movaps xmm1, xmm3
addps xmm1, xmm3
movaps xmm3, xmm1
subps xmm3, xmm5
movaps xmm1, xmm2
db 0Fh,059h,04Ch,024h,070h ; mulps xmm1, xmmword ptr [esp + 0x70]
db 0Fh,059h,094h,024h,080h,00h,00h,00h ; mulps xmm2, xmmword ptr [esp + 0x80]
movaps xmm5, xmm0
db 0Fh,059h,044h,024h,040h ; mulps xmm0, xmmword ptr [esp + 0x40]
db 0Fh,059h,06Ch,024h,030h ; mulps xmm5, xmmword ptr [esp + 0x30]
addps xmm5, xmm1
addps xmm0, xmm2
movaps xmm2, xmm0
db 0Fh,058h,094h,024h,00h,01h,00h,00h ; addps xmm2, xmmword ptr [esp + 0x100]
movaps xmm1, xmm5
db 0Fh,058h,08Ch,024h,0F0h,00h,00h,00h ; addps xmm1, xmmword ptr [esp + 0xf0]
mulps xmm1, xmm3
mulps xmm2, xmm3
movaps xmm0, xmm1
lea ecx, [edi + eax*1]
unpcklps xmm0, xmm2
movlps qword ptr [edi], xmm0
movhps qword ptr [ecx], xmm0
lea ecx, [edi + eax*2]
unpckhps xmm1, xmm2
movlps qword ptr [ecx], xmm1
lea ecx, [eax + eax*2]
add ecx, edi
movhps qword ptr [ecx], xmm1
mov ecx, ebx
shl ecx, 2
add esi, ecx
mov ecx, eax
shl ecx, 2
add edi, ecx
dec dword ptr [esp + 014h]
jne near ptr loc_7b87e3
jmp short loc_7b88ba
loc_7b88b7:
mov esi, dword ptr [ebp + 010h]
loc_7b88ba:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jbe short loc_7b88db
mov dword ptr [esp + 014h], eax
loc_7b88c6:
push dword ptr [ebp + 018h]
push esi
push edi
call near ptr _D3DXVec2TransformCoord@12
add edi, dword ptr [ebp + 0Ch]
add esi, ebx
dec dword ptr [esp + 014h]
jne short loc_7b88c6
loc_7b88db:
mov eax, dword ptr [esp + 018h]
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 018h
.text ends
end
