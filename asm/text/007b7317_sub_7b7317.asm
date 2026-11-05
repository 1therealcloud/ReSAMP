.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8de190:byte
extern unk_8de1a0:byte
extern unk_8de1b0:byte
extern unk_8de1c0:byte
public sub_7b7317
.text segment byte public use32 'CODE'
sub_7b7317:
push ebp
mov ebp, esp
movss xmm0, dword ptr [ebp + 01Ch]
movss xmm1, xmm0
mulss xmm1, xmm0
movss xmm2, xmm0
shufps xmm0, xmm0, 0
mulss xmm2, xmm1
shufps xmm1, xmm1, 0
db 0Fh,059h,05h ; mulps xmm0, xmmword ptr [0x8de1b0]
dd offset unk_8de1b0
shufps xmm2, xmm2, 0
db 0Fh,059h,0Dh ; mulps xmm1, xmmword ptr [0x8de1a0]
dd offset unk_8de1a0
addss xmm0, dword ptr ds:[unk_8de1c0]
db 0Fh,059h,015h ; mulps xmm2, xmmword ptr [0x8de190]
dd offset unk_8de190
addps xmm0, xmm1
addps xmm0, xmm2
mov eax, dword ptr [ebp + 0Ch]
movaps xmm1, xmm0
shufps xmm1, xmm0, 055h
movaps xmm2, xmm0
mov ecx, dword ptr [ebp + 010h]
shufps xmm2, xmm0, 0AAh
movaps xmm3, xmm0
shufps xmm3, xmm0, 0FFh
mov edx, dword ptr [ebp + 014h]
shufps xmm0, xmm0, 0
db 0Fh,010h,020h ; movups xmm4, xmmword ptr [eax]
mov eax, dword ptr [ebp + 018h]
mulps xmm4, xmm0
db 0Fh,010h,029h ; movups xmm5, xmmword ptr [ecx]
mulps xmm5, xmm1
db 0Fh,010h,032h ; movups xmm6, xmmword ptr [edx]
addps xmm4, xmm5
mulps xmm6, xmm2
addps xmm4, xmm6
db 0Fh,010h,038h ; movups xmm7, xmmword ptr [eax]
mov ecx, dword ptr [ebp + 8]
mulps xmm7, xmm3
addps xmm4, xmm7
db 0Fh,011h,021h ; movups xmmword ptr [ecx], xmm4
mov eax, dword ptr [ebp + 8]
pop ebp
ret 018h
.text ends
end
