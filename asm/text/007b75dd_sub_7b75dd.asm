.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b75dd
.text segment byte public use32 'CODE'
sub_7b75dd:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 010h
fldz
db 0C7h,044h,024h,00h,02Ah,0A9h,093h,03Dh ; mov dword ptr [esp], 0x3d93a92a
fstp dword ptr [esp + 4]
mov dword ptr [esp + 8], 03E59999Ah
mov dword ptr [esp + 0Ch], 03F372474h
mov eax, dword ptr [ebp + 0Ch]
movss xmm0, dword ptr [ebp + 010h]
movlps xmm1, qword ptr [eax + 8]
xorps xmm2, xmm2
movhps xmm1, qword ptr [eax]
movaps xmm3, xmm1
db 0Fh,059h,04Ch,024h,00h ; mulps xmm1, xmmword ptr [esp]
movhlps xmm2, xmm1
shufps xmm0, xmm0, 0
addps xmm1, xmm2
mov eax, dword ptr [eax + 0Ch]
shufps xmm2, xmm1, 1
addss xmm1, xmm2
shufps xmm1, xmm1, 0
mov ecx, dword ptr [ebp + 8]
subps xmm3, xmm1
mulps xmm3, xmm0
addps xmm3, xmm1
movhps qword ptr [ecx], xmm3
movlps qword ptr [ecx + 8], xmm3
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [ebp + 8]
mov esp, ebp
pop ebp
ret 0Ch
.text ends
end
