.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXVec2TransformNormal@12:near
extern sub_7b528f:near
public sub_7b5903
public loc_7b5964
public loc_7b59e2
public loc_7b59e5
public loc_7b59f1
public loc_7b5a06
.text segment byte public use32 'CODE'
sub_7b5903:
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
je near ptr loc_7b59e2
push dword ptr [ebp + 018h]
lea ecx, [esp + 034h]
call near ptr sub_7b528f
test esi, esi
mov eax, dword ptr [ebp + 0Ch]
jbe near ptr loc_7b59e2
db 0Fh,028h,04Ch,024h,020h ; movaps xmm1, xmmword ptr [esp + 0x20]
db 0Fh,028h,05Ch,024h,020h ; movaps xmm3, xmmword ptr [esp + 0x20]
mov dword ptr [esp + 014h], esi
mov esi, dword ptr [ebp + 010h]
loc_7b5964:
movlps xmm1, qword ptr [esi]
lea ecx, [esi + ebx*1]
movhps xmm1, qword ptr [ecx]
movaps xmm0, xmm1
lea ecx, [ebx + ebx*2]
add ecx, esi
lea edx, [esi + ebx*2]
movlps xmm3, qword ptr [edx]
movhps xmm3, qword ptr [ecx]
shufps xmm1, xmm3, 0DDh
movaps xmm2, xmm1
db 0Fh,059h,04Ch,024h,070h ; mulps xmm1, xmmword ptr [esp + 0x70]
db 0Fh,059h,094h,024h,080h,00h,00h,00h ; mulps xmm2, xmmword ptr [esp + 0x80]
movaps xmm4, xmm1
shufps xmm0, xmm3, 088h
movaps xmm1, xmm0
db 0Fh,059h,04Ch,024h,030h ; mulps xmm1, xmmword ptr [esp + 0x30]
db 0Fh,059h,044h,024h,040h ; mulps xmm0, xmmword ptr [esp + 0x40]
addps xmm0, xmm2
addps xmm1, xmm4
movaps xmm2, xmm1
lea ecx, [edi + eax*1]
unpcklps xmm2, xmm0
movlps qword ptr [edi], xmm2
movhps qword ptr [ecx], xmm2
lea ecx, [edi + eax*2]
unpckhps xmm1, xmm0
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
jne short loc_7b5964
jmp short loc_7b59e5
loc_7b59e2:
mov esi, dword ptr [ebp + 010h]
loc_7b59e5:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jbe short loc_7b5a06
mov dword ptr [esp + 014h], eax
loc_7b59f1:
push dword ptr [ebp + 018h]
push esi
push edi
call near ptr _D3DXVec2TransformNormal@12
add edi, dword ptr [ebp + 0Ch]
add esi, ebx
dec dword ptr [esp + 014h]
jne short loc_7b59f1
loc_7b5a06:
mov eax, dword ptr [esp + 018h]
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 018h
.text ends
end
