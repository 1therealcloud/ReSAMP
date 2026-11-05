.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b9bc5
public loc_7b9c1b
public loc_7b9c7b
.text segment byte public use32 'CODE'
sub_7b9bc5:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 020h
mov eax, dword ptr [ebp + 010h]
test al, 0Fh
mov ecx, dword ptr [ebp + 0Ch]
jne short loc_7b9c1b
db 0Fh,028h,04Ch,024h,010h ; movaps xmm1, xmmword ptr [esp + 0x10]
movlps xmm1, qword ptr [ecx]
mov ecx, dword ptr [ecx + 8]
db 0Fh,028h,050h,020h ; movaps xmm2, xmmword ptr [eax + 0x20]
mov dword ptr [esp + 0Ch], ecx
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
mulps xmm0, xmm2
movaps xmm2, xmm0
db 0Fh,028h,040h,010h ; movaps xmm0, xmmword ptr [eax + 0x10]
movaps xmm3, xmm1
shufps xmm3, xmm1, 055h
mulps xmm3, xmm0
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
movaps xmm4, xmm1
shufps xmm4, xmm1, 0
mulps xmm4, xmm0
movaps xmm0, xmm4
jmp short loc_7b9c7b
loc_7b9c1b:
db 0Fh,028h,044h,024h,010h ; movaps xmm0, xmmword ptr [esp + 0x10]
movlps xmm0, qword ptr [ecx]
mov ecx, dword ptr [ecx + 8]
db 0Fh,028h,054h,024h,010h ; movaps xmm2, xmmword ptr [esp + 0x10]
db 0Fh,028h,05Ch,024h,010h ; movaps xmm3, xmmword ptr [esp + 0x10]
mov dword ptr [esp + 0Ch], ecx
movss xmm1, dword ptr [esp + 0Ch]
shufps xmm1, xmm1, 0
lea edx, [eax + 020h]
movlps xmm2, qword ptr [edx]
lea ecx, [eax + 028h]
movhps xmm2, qword ptr [ecx]
mulps xmm2, xmm1
movaps xmm1, xmm0
shufps xmm1, xmm0, 055h
lea ecx, [eax + 018h]
lea edx, [eax + 010h]
movlps xmm3, qword ptr [edx]
movhps xmm3, qword ptr [ecx]
mulps xmm3, xmm1
movaps xmm1, xmm0
shufps xmm1, xmm0, 0
db 0Fh,028h,044h,024h,010h ; movaps xmm0, xmmword ptr [esp + 0x10]
movlps xmm0, qword ptr [eax]
lea ecx, [eax + 8]
movhps xmm0, qword ptr [ecx]
mulps xmm0, xmm1
loc_7b9c7b:
mov eax, dword ptr [ebp + 8]
addps xmm0, xmm3
addps xmm0, xmm2
movaps xmm1, xmm0
lea ecx, [eax + 8]
movhlps xmm1, xmm0
movlps qword ptr [eax], xmm0
movss dword ptr [ecx], xmm1
mov esp, ebp
pop ebp
ret 0Ch
.text ends
end
