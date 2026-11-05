.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8de4c0:byte
public sub_7ba534
.text segment byte public use32 'CODE'
sub_7ba534:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 010h
mov eax, dword ptr [ebp + 0Ch]
db 0Fh,028h,04Ch,024h,00h ; movaps xmm1, xmmword ptr [esp]
movlps xmm1, qword ptr [eax]
lea ecx, [eax + 8]
movhps xmm1, qword ptr [ecx]
mov eax, dword ptr [ebp + 8]
movaps xmm0, xmm1
mulps xmm0, xmm1
movaps xmm2, xmm0
movhlps xmm2, xmm0
addps xmm0, xmm2
movaps xmm2, xmm0
shufps xmm2, xmm0, 055h
addss xmm0, xmm2
db 0Fh,029h,044h,024h,00h ; movaps xmmword ptr [esp], xmm0
rcpss xmm2, xmm0
db 0F3h,0Fh,011h,054h,024h,00h ; movss dword ptr [esp], xmm2
db 0Fh,028h,054h,024h,00h ; movaps xmm2, xmmword ptr [esp]
movaps xmm3, xmm2
mulss xmm3, xmm0
movaps xmm0, xmm2
addss xmm0, xmm2
mulss xmm3, xmm2
subss xmm0, xmm3
movaps xmm2, xmm0
shufps xmm2, xmm0, 0
db 0Fh,028h,05h ; movaps xmm0, xmmword ptr [0x8de4c0]
dd offset unk_8de4c0
mulps xmm1, xmm0
mulps xmm1, xmm2
db 0Fh,011h,08h ; movups xmmword ptr [eax], xmm1
mov esp, ebp
pop ebp
ret 8
.text ends
end
