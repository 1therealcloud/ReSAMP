.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8de270:byte
extern unk_8de280:byte
extern unk_8de290:byte
extern unk_8de2a0:byte
extern unk_8de2b0:byte
extern unk_8de2c0:byte
extern unk_8de2d0:byte
extern unk_8de2e0:byte
public sub_7b7861
.text segment byte public use32 'CODE'
sub_7b7861:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 010h
mov eax, dword ptr [ebp + 0Ch]
db 0Fh,028h,04Ch,024h,00h ; movaps xmm1, xmmword ptr [esp]
db 0Fh,028h,015h ; movaps xmm2, xmmword ptr [0x8de2e0]
dd offset unk_8de2e0
lea ecx, [eax + 8]
movhps xmm1, qword ptr [ecx]
movlps xmm1, qword ptr [eax]
movaps xmm0, xmm1
andps xmm0, xmm2
mulps xmm0, xmm0
movaps xmm2, xmm0
movhlps xmm2, xmm0
addps xmm0, xmm2
movaps xmm2, xmm0
shufps xmm2, xmm0, 1
addss xmm0, xmm2
db 0Fh,029h,044h,024h,00h ; movaps xmmword ptr [esp], xmm0
rsqrtss xmm2, xmm0
db 0F3h,0Fh,011h,054h,024h,00h ; movss dword ptr [esp], xmm2
db 0Fh,028h,054h,024h,00h ; movaps xmm2, xmmword ptr [esp]
mulss xmm0, xmm2
mulss xmm0, xmm2
mov eax, offset unk_8de2d0
movss xmm3, dword ptr [eax]
subss xmm3, xmm0
mov eax, offset unk_8de2c0
movss xmm0, dword ptr [eax]
mov eax, dword ptr [ebp + 8]
mulss xmm0, xmm2
mulss xmm0, xmm3
db 0Fh,028h,01Dh ; movaps xmm3, xmmword ptr [0x8de2b0]
dd offset unk_8de2b0
movaps xmm2, xmm0
shufps xmm2, xmm0, 0
db 0Fh,028h,05h ; movaps xmm0, xmmword ptr [0x8de2a0]
dd offset unk_8de2a0
mulps xmm1, xmm2
mulps xmm0, xmm1
movaps xmm4, xmm0
movaps xmm2, xmm1
shufps xmm2, xmm1, 055h
mulps xmm4, xmm2
movaps xmm2, xmm4
db 0Fh,028h,025h ; movaps xmm4, xmmword ptr [0x8de290]
dd offset unk_8de290
addps xmm2, xmm3
movaps xmm5, xmm0
movaps xmm3, xmm1
shufps xmm3, xmm1, 0AAh
mulps xmm5, xmm3
movaps xmm3, xmm5
db 0Fh,028h,02Dh ; movaps xmm5, xmmword ptr [0x8de280]
dd offset unk_8de280
addps xmm3, xmm4
movaps xmm6, xmm0
movaps xmm4, xmm1
shufps xmm4, xmm1, 0FFh
mulps xmm6, xmm4
movaps xmm4, xmm6
addps xmm4, xmm5
db 0Fh,028h,02Dh ; movaps xmm5, xmmword ptr [0x8de270]
dd offset unk_8de270
movaps xmm6, xmm1
shufps xmm6, xmm1, 0
mulps xmm0, xmm6
lea ecx, [eax + 010h]
addps xmm0, xmm5
db 0Fh,011h,00h ; movups xmmword ptr [eax], xmm0
db 0Fh,011h,011h ; movups xmmword ptr [ecx], xmm2
lea ecx, [eax + 020h]
db 0Fh,011h,019h ; movups xmmword ptr [ecx], xmm3
lea ecx, [eax + 030h]
db 0Fh,011h,021h ; movups xmmword ptr [ecx], xmm4
mov esp, ebp
pop ebp
ret 8
.text ends
end
