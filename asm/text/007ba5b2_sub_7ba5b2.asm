.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_7c381f:near
extern unk_8828d0:byte
extern unk_8828e0:byte
public sub_7ba5b2
.text segment byte public use32 'CODE'
sub_7ba5b2:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 020h
movss xmm1, dword ptr [ebp + 014h]
db 0F3h,0Fh,011h,04Ch,024h,00h ; movss dword ptr [esp], xmm1
movss xmm1, dword ptr [ebp + 010h]
mov eax, offset unk_8828e0
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
movss dword ptr [esp + 4], xmm1
movss xmm1, dword ptr [ebp + 0Ch]
lea eax, [esp + 010h]
push eax
movss dword ptr [esp + 0Ch], xmm1
movss xmm1, dword ptr ds:[fZero]
lea eax, [esp + 4]
movss dword ptr [esp + 010h], xmm1
db 0Fh,028h,04Ch,024h,04h ; movaps xmm1, xmmword ptr [esp + 4]
push eax
lea eax, [esp + 8]
mulps xmm1, xmm0
push eax
db 0Fh,029h,04Ch,024h,0Ch ; movaps xmmword ptr [esp + 0xc], xmm1
call near ptr sub_7c381f
db 0Fh,028h,044h,024h,00h ; movaps xmm0, xmmword ptr [esp]
movaps xmm1, xmm0
db 0Fh,0C6h,04Ch,024h,010h,099h ; shufps xmm1, xmmword ptr [esp + 0x10], 0x99
db 0Fh,0C6h,044h,024h,010h,00h ; shufps xmm0, xmmword ptr [esp + 0x10], 0
movaps xmm2, xmm1
shufps xmm2, xmm1, 0F7h
movaps xmm3, xmm1
shufps xmm3, xmm1, 0A8h
shufps xmm0, xmm0, 08Ah
movaps xmm1, xmm0
shufps xmm1, xmm0, 08Ah
movaps xmm5, xmm3
mulps xmm0, xmm2
mulps xmm0, xmm3
shufps xmm5, xmm3, 1
mov eax, offset unk_8828d0
db 0Fh,028h,020h ; movaps xmm4, xmmword ptr [eax]
mov eax, dword ptr [ebp + 8]
movaps xmm3, xmm2
shufps xmm3, xmm2, 051h
mulps xmm1, xmm3
mulps xmm1, xmm5
xorps xmm1, xmm4
addps xmm0, xmm1
db 0Fh,011h,00h ; movups xmmword ptr [eax], xmm0
mov esp, ebp
pop ebp
ret 010h
.text ends
end
