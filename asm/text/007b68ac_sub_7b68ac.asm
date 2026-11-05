.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b68ac
.text segment byte public use32 'CODE'
sub_7b68ac:
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 8]
db 0Fh,010h,019h ; movups xmm3, xmmword ptr [ecx]
movss xmm2, dword ptr [eax]
shufps xmm2, xmm2, 0
db 0Fh,010h,061h,010h ; movups xmm4, xmmword ptr [ecx + 0x10]
mulps xmm2, xmm3
movss xmm1, dword ptr [eax + 4]
shufps xmm1, xmm1, 0
db 0Fh,010h,059h,030h ; movups xmm3, xmmword ptr [ecx + 0x30]
mulps xmm1, xmm4
mov eax, dword ptr [esp + 4]
addps xmm2, xmm3
addps xmm2, xmm1
rcpps xmm0, xmm2
movaps xmm1, xmm0
mulps xmm1, xmm0
addps xmm0, xmm0
mulps xmm1, xmm2
subps xmm0, xmm1
shufps xmm1, xmm1, 0FFh
mulps xmm2, xmm1
movlps qword ptr [eax], xmm2
mov eax, dword ptr [esp + 4]
ret 0Ch
.text ends
end
