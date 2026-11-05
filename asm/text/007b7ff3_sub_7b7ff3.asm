.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b7ff3
.text segment byte public use32 'CODE'
sub_7b7ff3:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 030h
mov eax, dword ptr [ebp + 010h]
db 0Fh,028h,05Ch,024h,020h ; movaps xmm3, xmmword ptr [esp + 0x20]
movlps xmm3, qword ptr [eax]
db 0Fh,028h,064h,024h,020h ; movaps xmm4, xmmword ptr [esp + 0x20]
db 0Fh,028h,06Ch,024h,020h ; movaps xmm5, xmmword ptr [esp + 0x20]
db 0Fh,028h,054h,024h,010h ; movaps xmm2, xmmword ptr [esp + 0x10]
lea ecx, [eax + 8]
movhps xmm3, qword ptr [ecx]
lea edx, [eax + 010h]
movlps xmm4, qword ptr [edx]
lea ecx, [eax + 018h]
movhps xmm4, qword ptr [ecx]
lea ecx, [eax + 028h]
lea edx, [eax + 020h]
movlps xmm5, qword ptr [edx]
movhps xmm5, qword ptr [ecx]
lea ecx, [eax + 038h]
add eax, 030h
movlps xmm2, qword ptr [eax]
movhps xmm2, qword ptr [ecx]
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [esp + 0Ch], ecx
movss xmm0, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 8]
shufps xmm0, xmm0, 0
mulps xmm0, xmm2
movaps xmm1, xmm0
mov dword ptr [esp + 0Ch], ecx
movss xmm0, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 4]
shufps xmm0, xmm0, 0
mulps xmm0, xmm5
movaps xmm6, xmm0
mov dword ptr [esp + 0Ch], ecx
movss xmm0, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
shufps xmm0, xmm0, 0
mulps xmm0, xmm4
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [eax + 01Ch]
movaps xmm7, xmm0
movss xmm0, dword ptr [esp + 0Ch]
shufps xmm0, xmm0, 0
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [eax + 018h]
mulps xmm0, xmm3
addps xmm0, xmm7
addps xmm0, xmm6
addps xmm0, xmm1
movss xmm1, dword ptr [esp + 0Ch]
shufps xmm1, xmm1, 0
mulps xmm1, xmm2
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [eax + 014h]
db 0Fh,029h,054h,024h,010h ; movaps xmmword ptr [esp + 0x10], xmm2
movaps xmm2, xmm1
movss xmm1, dword ptr [esp + 0Ch]
shufps xmm1, xmm1, 0
mulps xmm1, xmm5
movaps xmm6, xmm1
mov dword ptr [esp + 0Ch], ecx
movss xmm1, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 010h]
shufps xmm1, xmm1, 0
mulps xmm1, xmm4
movaps xmm7, xmm1
mov dword ptr [esp + 0Ch], ecx
movss xmm1, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 02Ch]
shufps xmm1, xmm1, 0
mulps xmm1, xmm3
addps xmm1, xmm7
addps xmm1, xmm6
addps xmm1, xmm2
db 0Fh,029h,04Ch,024h,020h ; movaps xmmword ptr [esp + 0x20], xmm1
mov dword ptr [esp + 0Ch], ecx
movss xmm1, dword ptr [esp + 0Ch]
shufps xmm1, xmm1, 0
db 0Fh,059h,04Ch,024h,010h ; mulps xmm1, xmmword ptr [esp + 0x10]
movaps xmm2, xmm1
mov ecx, dword ptr [eax + 028h]
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [eax + 024h]
movss xmm1, dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [eax + 020h]
shufps xmm1, xmm1, 0
mulps xmm1, xmm5
movaps xmm6, xmm1
movss xmm1, dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [eax + 03Ch]
shufps xmm1, xmm1, 0
mulps xmm1, xmm4
movaps xmm7, xmm1
movss xmm1, dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [eax + 038h]
shufps xmm1, xmm1, 0
mulps xmm1, xmm3
addps xmm1, xmm7
addps xmm1, xmm6
addps xmm1, xmm2
movss xmm2, dword ptr [esp + 0Ch]
shufps xmm2, xmm2, 0
db 0Fh,059h,054h,024h,010h ; mulps xmm2, xmmword ptr [esp + 0x10]
movaps xmm6, xmm2
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [eax + 034h]
mov eax, dword ptr [eax + 030h]
movss xmm2, dword ptr [esp + 0Ch]
shufps xmm2, xmm2, 0
mulps xmm2, xmm5
movaps xmm5, xmm2
mov dword ptr [esp + 0Ch], ecx
movss xmm2, dword ptr [esp + 0Ch]
shufps xmm2, xmm2, 0
mulps xmm2, xmm4
movaps xmm4, xmm2
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [ebp + 8]
movss xmm2, dword ptr [esp + 0Ch]
shufps xmm2, xmm2, 0
mulps xmm2, xmm3
addps xmm2, xmm4
movaps xmm4, xmm2
movaps xmm2, xmm0
db 0Fh,014h,054h,024h,020h ; unpcklps xmm2, xmmword ptr [esp + 0x20]
db 0Fh,015h,044h,024h,020h ; unpckhps xmm0, xmmword ptr [esp + 0x20]
movlps qword ptr [eax], xmm2
addps xmm4, xmm5
addps xmm4, xmm6
movaps xmm3, xmm1
lea ecx, [eax + 8]
unpcklps xmm3, xmm4
movlps qword ptr [ecx], xmm3
lea ecx, [eax + 010h]
movhps qword ptr [ecx], xmm2
lea ecx, [eax + 018h]
movhps qword ptr [ecx], xmm3
lea ecx, [eax + 020h]
movlps qword ptr [ecx], xmm0
lea ecx, [eax + 028h]
unpckhps xmm1, xmm4
movlps qword ptr [ecx], xmm1
lea ecx, [eax + 030h]
movhps qword ptr [ecx], xmm0
lea ecx, [eax + 038h]
movhps qword ptr [ecx], xmm1
mov esp, ebp
pop ebp
ret 0Ch
.text ends
end
