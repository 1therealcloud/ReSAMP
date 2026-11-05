.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8de210:byte
public sub_7b6e36
.text segment byte public use32 'CODE'
sub_7b6e36:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 010h
mov eax, dword ptr [ebp + 0Ch]
db 0Fh,028h,07Ch,024h,00h ; movaps xmm7, xmmword ptr [esp]
movlps xmm7, qword ptr [eax]
db 0Fh,028h,044h,024h,00h ; movaps xmm0, xmmword ptr [esp]
db 0Fh,028h,054h,024h,00h ; movaps xmm2, xmmword ptr [esp]
lea ecx, [eax + 8]
movhps xmm7, qword ptr [ecx]
mov eax, dword ptr [ebp + 010h]
movlps xmm0, qword ptr [eax]
lea ecx, [eax + 8]
movhps xmm0, qword ptr [ecx]
mov eax, dword ptr [ebp + 014h]
movlps xmm2, qword ptr [eax]
shufps xmm0, xmm0, 039h
movaps xmm1, xmm0
movaps xmm3, xmm0
lea ecx, [eax + 8]
movhps xmm2, qword ptr [ecx]
mov eax, dword ptr [ebp + 8]
mulps xmm1, xmm2
shufps xmm2, xmm2, 04Eh
mulps xmm3, xmm2
shufps xmm2, xmm2, 039h
mulps xmm0, xmm2
movaps xmm2, xmm1
shufps xmm2, xmm1, 04Eh
movaps xmm4, xmm3
shufps xmm4, xmm3, 039h
db 0Fh,029h,044h,024h,00h ; movaps xmmword ptr [esp], xmm0
subps xmm4, xmm2
movaps xmm2, xmm0
shufps xmm2, xmm0, 04Eh
db 0Fh,05Ch,054h,024h,00h ; subps xmm2, xmmword ptr [esp]
movaps xmm5, xmm1
shufps xmm5, xmm1, 039h
movaps xmm0, xmm7
shufps xmm0, xmm7, 039h
db 0Fh,028h,03Dh ; movaps xmm7, xmmword ptr [0x8de210]
dd offset unk_8de210
movaps xmm1, xmm0
shufps xmm1, xmm0, 039h
movaps xmm6, xmm3
movaps xmm3, xmm1
shufps xmm3, xmm1, 039h
mulps xmm0, xmm4
subps xmm6, xmm5
mulps xmm1, xmm2
addps xmm0, xmm1
mulps xmm3, xmm6
addps xmm0, xmm3
xorps xmm0, xmm7
db 0Fh,011h,00h ; movups xmmword ptr [eax], xmm0
mov esp, ebp
pop ebp
ret 010h
.text ends
end
