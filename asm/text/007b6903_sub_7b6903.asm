.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b6903
.text segment byte public use32 'CODE'
sub_7b6903:
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 8]
movss xmm2, dword ptr [eax]
db 0Fh,010h,019h ; movups xmm3, xmmword ptr [ecx]
shufps xmm2, xmm2, 0
db 0Fh,010h,061h,010h ; movups xmm4, xmmword ptr [ecx + 0x10]
movss xmm1, dword ptr [eax + 4]
mulps xmm2, xmm3
shufps xmm1, xmm1, 0
mulps xmm1, xmm4
mov eax, dword ptr [esp + 4]
addps xmm2, xmm1
movlps qword ptr [eax], xmm2
mov eax, dword ptr [esp + 4]
ret 0Ch
.text ends
end
