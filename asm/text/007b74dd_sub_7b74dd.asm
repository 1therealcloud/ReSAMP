.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b74dd
.text segment byte public use32 'CODE'
sub_7b74dd:
xorps xmm2, xmm2
movss xmm0, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 8]
shufps xmm0, xmm0, 0
xorps xmm3, xmm3
mov ecx, dword ptr [esp + 0Ch]
movhps xmm2, qword ptr [eax]
movss xmm1, dword ptr [esp + 018h]
movhps xmm3, qword ptr [ecx]
xorps xmm4, xmm4
shufps xmm1, xmm1, 0
mov eax, dword ptr [esp + 010h]
subps xmm3, xmm2
movhps xmm4, qword ptr [eax]
mulps xmm3, xmm0
subps xmm4, xmm2
mov eax, dword ptr [esp + 4]
addps xmm3, xmm2
mulps xmm4, xmm1
addps xmm3, xmm4
movhps qword ptr [eax], xmm3
mov eax, dword ptr [esp + 4]
ret 018h
.text ends
end
