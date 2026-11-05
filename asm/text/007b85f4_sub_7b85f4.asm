.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXVec2Transform@12:near
extern sub_7b528f:near
public sub_7b85f4
public loc_7b8655
public loc_7b8751
public loc_7b8754
public loc_7b8760
public loc_7b8775
.text segment byte public use32 'CODE'
sub_7b85f4:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 0124h
mov eax, dword ptr [ebp + 01Ch]
push ebx
push esi
mov esi, dword ptr [ebp + 8]
push edi
mov edi, dword ptr [ebp + 0Ch]
push 0Ah
mov edx, eax
and edx, 0FFFFFFFCh
pop ecx
cmp ecx, eax
sbb ebx, ebx
and ebx, edx
sub eax, ebx
shr ebx, 2
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 018h], esi
je near ptr loc_7b8751
push dword ptr [ebp + 018h]
lea ecx, [esp + 034h]
call near ptr sub_7b528f
test ebx, ebx
mov eax, dword ptr [ebp + 014h]
jbe near ptr loc_7b8751
db 0Fh,028h,04Ch,024h,020h ; movaps xmm1, xmmword ptr [esp + 0x20]
db 0Fh,028h,054h,024h,020h ; movaps xmm2, xmmword ptr [esp + 0x20]
mov dword ptr [esp + 014h], ebx
mov ebx, dword ptr [ebp + 010h]
loc_7b8655:
movlps xmm1, qword ptr [ebx]
lea ecx, [ebx + eax*1]
movhps xmm1, qword ptr [ecx]
lea edx, [ebx + eax*2]
movlps xmm2, qword ptr [edx]
movaps xmm0, xmm1
lea ecx, [eax + eax*2]
add ecx, ebx
movhps xmm2, qword ptr [ecx]
shufps xmm0, xmm2, 088h
shufps xmm1, xmm2, 0DDh
movaps xmm3, xmm1
db 0Fh,059h,04Ch,024h,070h ; mulps xmm1, xmmword ptr [esp + 0x70]
movaps xmm2, xmm0
db 0Fh,059h,054h,024h,030h ; mulps xmm2, xmmword ptr [esp + 0x30]
addps xmm2, xmm1
movaps xmm1, xmm2
db 0Fh,058h,08Ch,024h,0F0h,00h,00h,00h ; addps xmm1, xmmword ptr [esp + 0xf0]
movaps xmm4, xmm0
db 0Fh,059h,064h,024h,040h ; mulps xmm4, xmmword ptr [esp + 0x40]
movaps xmm2, xmm3
db 0Fh,059h,094h,024h,080h,00h,00h,00h ; mulps xmm2, xmmword ptr [esp + 0x80]
addps xmm4, xmm2
db 0Fh,058h,0A4h,024h,00h,01h,00h,00h ; addps xmm4, xmmword ptr [esp + 0x100]
movaps xmm5, xmm0
db 0Fh,059h,06Ch,024h,050h ; mulps xmm5, xmmword ptr [esp + 0x50]
db 0Fh,059h,044h,024h,060h ; mulps xmm0, xmmword ptr [esp + 0x60]
movaps xmm2, xmm3
db 0Fh,059h,094h,024h,090h,00h,00h,00h ; mulps xmm2, xmmword ptr [esp + 0x90]
db 0Fh,059h,09Ch,024h,0A0h,00h,00h,00h ; mulps xmm3, xmmword ptr [esp + 0xa0]
addps xmm5, xmm2
addps xmm0, xmm3
movaps xmm2, xmm5
db 0Fh,058h,094h,024h,010h,01h,00h,00h ; addps xmm2, xmmword ptr [esp + 0x110]
movaps xmm5, xmm0
db 0Fh,058h,0ACh,024h,020h,01h,00h,00h ; addps xmm5, xmmword ptr [esp + 0x120]
movaps xmm0, xmm1
lea ecx, [esi + 080h]
unpcklps xmm0, xmm4
movlps qword ptr [esi], xmm0
movaps xmm3, xmm2
unpcklps xmm3, xmm5
movlps qword ptr [ecx], xmm3
lea ecx, [esi + edi*1]
movhps qword ptr [ecx], xmm0
lea ecx, [edi + esi*1 + 8]
movhps qword ptr [ecx], xmm3
lea ecx, [esi + edi*2]
unpckhps xmm1, xmm4
movlps qword ptr [ecx], xmm1
lea ecx, [esi + edi*2 + 8]
unpckhps xmm2, xmm5
movlps qword ptr [ecx], xmm2
lea ecx, [edi + edi*2]
lea edx, [ecx + esi*1]
lea ecx, [ecx + esi*1 + 8]
movhps qword ptr [edx], xmm1
movhps qword ptr [ecx], xmm2
mov ecx, eax
shl ecx, 2
add ebx, ecx
mov ecx, edi
shl ecx, 2
add esi, ecx
dec dword ptr [esp + 014h]
jne near ptr loc_7b8655
jmp short loc_7b8754
loc_7b8751:
mov ebx, dword ptr [ebp + 010h]
loc_7b8754:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jbe short loc_7b8775
mov dword ptr [esp + 014h], eax
loc_7b8760:
push dword ptr [ebp + 018h]
push ebx
push esi
call near ptr _D3DXVec2Transform@12
add ebx, dword ptr [ebp + 014h]
add esi, edi
dec dword ptr [esp + 014h]
jne short loc_7b8760
loc_7b8775:
mov eax, dword ptr [esp + 018h]
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 018h
.text ends
end
