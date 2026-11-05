.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b6a06
.text segment byte public use32 'CODE'
sub_7b6a06:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 4]
movlps xmm0, qword ptr [ecx]
movhps xmm0, qword ptr [ecx + 8]
movlps xmm1, qword ptr [ecx + 010h]
movhps xmm1, qword ptr [ecx + 018h]
movlps xmm2, qword ptr [ecx + 020h]
movhps xmm2, qword ptr [ecx + 028h]
movlps xmm3, qword ptr [ecx + 030h]
movhps xmm3, qword ptr [ecx + 038h]
movss xmm4, dword ptr [eax]
movss xmm5, dword ptr [eax + 4]
movss xmm6, dword ptr [eax + 8]
movss xmm7, dword ptr [eax + 0Ch]
shufps xmm4, xmm4, 0
shufps xmm5, xmm5, 0
shufps xmm6, xmm6, 0
shufps xmm7, xmm7, 0
mulps xmm4, xmm0
mulps xmm5, xmm1
mulps xmm6, xmm2
mulps xmm7, xmm3
addps xmm4, xmm5
addps xmm6, xmm7
addps xmm4, xmm6
movss xmm5, dword ptr [eax + 010h]
movss xmm6, dword ptr [eax + 014h]
movss xmm7, dword ptr [eax + 018h]
shufps xmm5, xmm5, 0
shufps xmm6, xmm6, 0
shufps xmm7, xmm7, 0
mulps xmm5, xmm0
mulps xmm6, xmm1
mulps xmm7, xmm2
addps xmm5, xmm6
addps xmm5, xmm7
movss xmm6, dword ptr [eax + 01Ch]
shufps xmm6, xmm6, 0
mulps xmm6, xmm3
addps xmm5, xmm6
movss xmm6, dword ptr [eax + 020h]
movss xmm7, dword ptr [eax + 024h]
shufps xmm6, xmm6, 0
shufps xmm7, xmm7, 0
mulps xmm6, xmm0
mulps xmm7, xmm1
addps xmm6, xmm7
movss xmm7, dword ptr [eax + 028h]
shufps xmm7, xmm7, 0
mulps xmm7, xmm2
addps xmm6, xmm7
movss xmm7, dword ptr [eax + 02Ch]
shufps xmm7, xmm7, 0
mulps xmm7, xmm3
addps xmm6, xmm7
movss xmm7, dword ptr [eax + 030h]
shufps xmm7, xmm7, 0
mulps xmm0, xmm7
movss xmm7, dword ptr [eax + 034h]
shufps xmm7, xmm7, 0
mulps xmm1, xmm7
movss xmm7, dword ptr [eax + 038h]
shufps xmm7, xmm7, 0
mulps xmm2, xmm7
movss xmm7, dword ptr [eax + 03Ch]
shufps xmm7, xmm7, 0
mulps xmm3, xmm7
movlps qword ptr [edx], xmm4
movhps qword ptr [edx + 8], xmm4
addps xmm0, xmm1
movlps qword ptr [edx + 010h], xmm5
movhps qword ptr [edx + 018h], xmm5
addps xmm2, xmm3
movlps qword ptr [edx + 020h], xmm6
movhps qword ptr [edx + 028h], xmm6
addps xmm0, xmm2
movlps qword ptr [edx + 030h], xmm0
movhps qword ptr [edx + 038h], xmm0
mov eax, dword ptr [esp + 4]
ret 0Ch
.text ends
end
