.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b7494
.text segment byte public use32 'CODE'
sub_7b7494:
movss xmm0, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 8]
shufps xmm0, xmm0, 0
mov ecx, dword ptr [esp + 0Ch]
db 0Fh,010h,010h ; movups xmm2, xmmword ptr [eax]
movss xmm1, dword ptr [esp + 018h]
db 0Fh,010h,019h ; movups xmm3, xmmword ptr [ecx]
shufps xmm1, xmm1, 0
mov eax, dword ptr [esp + 010h]
subps xmm3, xmm2
db 0Fh,010h,020h ; movups xmm4, xmmword ptr [eax]
mulps xmm3, xmm0
subps xmm4, xmm2
mov eax, dword ptr [esp + 4]
addps xmm3, xmm2
mulps xmm4, xmm1
addps xmm3, xmm4
db 0Fh,011h,018h ; movups xmmword ptr [eax], xmm3
mov eax, dword ptr [esp + 4]
ret 018h
.text ends
end
