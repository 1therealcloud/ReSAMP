.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_882940:byte
extern unk_882950:byte
extern unk_882960:byte
extern unk_882970:byte
extern unk_882980:byte
extern unk_882990:byte
extern unk_8829a0:byte
extern unk_8829c0:byte
extern unk_8829d0:byte
public sub_7c2ca4
public loc_7c2d4a
public loc_7c2d90
.text segment byte public use32 'CODE'
sub_7c2ca4:
push ebp
mov ebp, esp
push ebx
mov eax, dword ptr [ebp + 0Ch]
movss xmm2, dword ptr [ebp + 8]
shufps xmm2, xmm2, 0
db 0Fh,028h,0Dh ; movaps xmm1, xmmword ptr [0x882970]
dd offset unk_882970
movaps xmm0, xmm1
andnps xmm0, xmm2
andps xmm1, xmm2
movaps xmm6, xmm1
db 0Fh,028h,03Dh ; movaps xmm7, xmmword ptr [0x8829c0]
dd offset unk_8829c0
cmpleps xmm6, xmm7
movmskps ebx, xmm6
cmp ebx, 0Fh
je short loc_7c2d4a
movaps xmm3, xmm2
test ebx, ebx
jne short loc_7c2d4a
db 0Fh,028h,01Dh ; movaps xmm3, xmmword ptr [0x8829d0]
dd offset unk_8829d0
cmpltps xmm2, xmm3
db 0Fh,028h,02Dh ; movaps xmm5, xmmword ptr [0x8829a0]
dd offset unk_8829a0
subps xmm5, xmm1
db 0Fh,059h,02Dh ; mulps xmm5, xmmword ptr [0x8829c0]
dd offset unk_8829c0
sqrtps xmm6, xmm5
addps xmm6, xmm6
movaps xmm7, xmm5
mulps xmm7, xmm5
db 0Fh,028h,0Dh ; movaps xmm1, xmmword ptr [0x882960]
dd offset unk_882960
mulps xmm1, xmm7
db 0Fh,058h,0Dh ; addps xmm1, xmmword ptr [0x882950]
dd offset unk_882950
mulps xmm7, xmm1
db 0Fh,058h,03Dh ; addps xmm7, xmmword ptr [0x882940]
dd offset unk_882940
movaps xmm4, xmm7
shufps xmm4, xmm7, 055h
mulps xmm5, xmm4
addps xmm7, xmm5
mulps xmm7, xmm6
orps xmm7, xmm0
db 0Fh,054h,015h ; andps xmm2, xmmword ptr [0x882990]
dd offset unk_882990
addps xmm2, xmm7
addps xmm2, xmm2
movss dword ptr [eax], xmm2
jmp short loc_7c2d90
loc_7c2d4a:
mulps xmm1, xmm1
movaps xmm4, xmm1
mulps xmm4, xmm1
db 0Fh,028h,05h ; movaps xmm0, xmmword ptr [0x882960]
dd offset unk_882960
mulps xmm0, xmm4
db 0Fh,058h,05h ; addps xmm0, xmmword ptr [0x882950]
dd offset unk_882950
mulps xmm4, xmm0
db 0Fh,058h,025h ; addps xmm4, xmmword ptr [0x882940]
dd offset unk_882940
movaps xmm3, xmm4
shufps xmm3, xmm4, 055h
mulss xmm1, xmm3
addps xmm4, xmm1
mulps xmm4, xmm2
db 0Fh,028h,0Dh ; movaps xmm1, xmmword ptr [0x882980]
dd offset unk_882980
subps xmm1, xmm4
addps xmm1, xmm1
movss dword ptr [eax], xmm1
loc_7c2d90:
pop ebx
pop ebp
ret 8
.text ends
end
