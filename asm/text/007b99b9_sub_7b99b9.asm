.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8de3c0:byte
extern unk_8de3d0:byte
extern unk_8de3e0:byte
public sub_7b99b9
.text segment byte public use32 'CODE'
sub_7b99b9:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 010h
mov eax, dword ptr [ebp + 0Ch]
lea ecx, [eax + 8]
movss xmm2, dword ptr [ecx]
movhps xmm2, qword ptr [eax]
mov eax, dword ptr [ebp + 010h]
lea ecx, [eax + 8]
movss xmm0, dword ptr [ecx]
movhps xmm0, qword ptr [eax]
mov eax, dword ptr [ebp + 014h]
movaps xmm1, xmm0
db 0Fh,028h,02Dh ; movaps xmm5, xmmword ptr [0x8de3e0]
dd offset unk_8de3e0
lea ecx, [eax + 8]
movaps xmm0, xmm2
subps xmm0, xmm1
movss xmm1, dword ptr [ecx]
movhps xmm1, qword ptr [eax]
movaps xmm3, xmm1
movaps xmm4, xmm0
shufps xmm4, xmm0, 078h
mov eax, dword ptr [ebp + 8]
movaps xmm1, xmm2
subps xmm1, xmm3
movaps xmm3, xmm1
shufps xmm3, xmm1, 063h
mulps xmm4, xmm3
movaps xmm3, xmm0
shufps xmm3, xmm0, 063h
movaps xmm0, xmm1
shufps xmm0, xmm1, 078h
mulps xmm0, xmm3
subps xmm0, xmm4
movaps xmm1, xmm0
mulps xmm1, xmm0
movaps xmm3, xmm1
movhlps xmm3, xmm1
addps xmm1, xmm3
movaps xmm3, xmm1
shufps xmm3, xmm1, 1
addss xmm1, xmm3
db 0Fh,029h,04Ch,024h,00h ; movaps xmmword ptr [esp], xmm1
rsqrtss xmm3, xmm1
db 0F3h,0Fh,011h,05Ch,024h,00h ; movss dword ptr [esp], xmm3
db 0Fh,028h,05Ch,024h,00h ; movaps xmm3, xmmword ptr [esp]
movaps xmm4, xmm1
mulss xmm4, xmm3
mulss xmm4, xmm3
subss xmm5, xmm4
db 0Fh,028h,025h ; movaps xmm4, xmmword ptr [0x8de3d0]
dd offset unk_8de3d0
mulss xmm4, xmm3
movaps xmm3, xmm4
mulss xmm3, xmm5
movaps xmm4, xmm3
shufps xmm4, xmm3, 0
mulps xmm0, xmm4
db 0Fh,011h,00h ; movups xmmword ptr [eax], xmm0
movaps xmm3, xmm2
shufps xmm3, xmm2, 0Eh
db 0Fh,028h,015h ; movaps xmm2, xmmword ptr [0x8de3c0]
dd offset unk_8de3c0
mulps xmm0, xmm3
movaps xmm3, xmm0
shufps xmm3, xmm0, 055h
movhlps xmm1, xmm0
addss xmm1, xmm3
addss xmm0, xmm1
lea ecx, [eax + 0Ch]
xorps xmm0, xmm2
movss dword ptr [ecx], xmm0
mov esp, ebp
pop ebp
ret 010h
.text ends
end
