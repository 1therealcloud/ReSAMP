.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_882790:byte
extern unk_8827a0:byte
extern unk_8827b0:byte
public sub_7b4e06
.text segment byte public use32 'CODE'
sub_7b4e06:
push ebp
mov ebp, esp
push ebx
mov eax, dword ptr [ebp + 010h]
mov ebx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp + 8]
movlps xmm1, qword ptr [eax]
movhps xmm1, qword ptr [eax + 8]
movlps xmm0, qword ptr [ebx]
movhps xmm0, qword ptr [ebx + 8]
movaps xmm2, xmm1
shufps xmm1, xmm1, 0FFh
mulps xmm1, xmm0
movaps xmm3, xmm2
shufps xmm2, xmm2, 0
shufps xmm0, xmm0, 01Bh
db 0Fh,057h,015h ; xorps xmm2, xmmword ptr [0x8827b0]
dd offset unk_8827b0
mulps xmm2, xmm0
addps xmm1, xmm2
movaps xmm2, xmm3
shufps xmm3, xmm3, 055h
shufps xmm0, xmm0, 0B1h
db 0Fh,057h,01Dh ; xorps xmm3, xmmword ptr [0x8827a0]
dd offset unk_8827a0
mulps xmm3, xmm0
addps xmm1, xmm3
shufps xmm2, xmm2, 0AAh
shufps xmm0, xmm0, 01Bh
db 0Fh,057h,015h ; xorps xmm2, xmmword ptr [0x882790]
dd offset unk_882790
mulps xmm2, xmm0
addps xmm1, xmm2
movlps qword ptr [edx], xmm1
movhps qword ptr [edx + 8], xmm1
mov eax, dword ptr [ebp + 8]
pop ebx
pop ebp
ret 0Ch
.text ends
end
