.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b7437
.text segment byte public use32 'CODE'
sub_7b7437:
movss xmm0, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 8]
shufps xmm0, xmm0, 0
movss xmm2, dword ptr [eax + 8]
mov ecx, dword ptr [esp + 0Ch]
movhps xmm2, qword ptr [eax]
movss xmm1, dword ptr [esp + 018h]
movss xmm3, dword ptr [ecx + 8]
movhps xmm3, qword ptr [ecx]
shufps xmm1, xmm1, 0
mov eax, dword ptr [esp + 010h]
subps xmm3, xmm2
movss xmm4, dword ptr [eax + 8]
movhps xmm4, qword ptr [eax]
mulps xmm3, xmm0
subps xmm4, xmm2
mov eax, dword ptr [esp + 4]
addps xmm3, xmm2
mulps xmm4, xmm1
addps xmm3, xmm4
movss dword ptr [eax + 8], xmm3
movhps qword ptr [eax], xmm3
mov eax, dword ptr [esp + 4]
ret 018h
.text ends
end
