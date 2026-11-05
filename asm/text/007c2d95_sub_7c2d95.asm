.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8de670:byte
extern unk_8de680:byte
extern unk_8de690:byte
extern unk_8de6a0:byte
extern unk_8de6b0:byte
extern unk_8de6c0:byte
extern unk_8de6d0:byte
extern unk_8de6e0:byte
extern unk_8de6f0:byte
extern unk_8de700:byte
extern unk_8de710:byte
extern unk_8de720:byte
extern unk_8de730:byte
public sub_7c2d95
public loc_7c2de5
public loc_7c2e11
public loc_7c2e85
public loc_7c2eed
.text segment byte public use32 'CODE'
sub_7c2d95:
movaps xmm1, xmm0
mov edx, esp
db 0Fh,028h,035h ; movaps xmm6, xmmword ptr [0x8de730]
dd offset unk_8de730
sub edx, 040h
db 0Fh,028h,02Dh ; movaps xmm5, xmmword ptr [0x8de720]
dd offset unk_8de720
and edx, 0FFFFFFF0h
db 0Fh,054h,0Dh ; andps xmm1, xmmword ptr [0x8de710]
dd offset unk_8de710
lea eax, [edx]
db 0Fh,029h,02h ; movaps xmmword ptr [edx], xmm0
movaps xmm7, xmm1
db 0Fh,028h,025h ; movaps xmm4, xmmword ptr [0x8de700]
dd offset unk_8de700
db 0Fh,0C2h,03Dh ; cmpleps xmm7, xmmword ptr [0x8de6f0]
dd offset unk_8de6f0
db 02h
db 0Fh,028h,01Dh ; movaps xmm3, xmmword ptr [0x8de6e0]
dd offset unk_8de6e0
movmskps eax, xmm7
db 0Fh,028h,015h ; movaps xmm2, xmmword ptr [0x8de6d0]
dd offset unk_8de6d0
cmp eax, 0Fh
jne short loc_7c2e11
xorps xmm7, xmm7
loc_7c2de5:
movaps xmm1, xmm0
mulps xmm1, xmm0
mulps xmm2, xmm1
addps xmm2, xmm3
mulps xmm2, xmm1
addps xmm2, xmm4
mulps xmm2, xmm1
addps xmm2, xmm5
mulps xmm2, xmm1
addps xmm2, xmm6
mulps xmm0, xmm2
xorps xmm0, xmm7
jmp near ptr loc_7c2eed
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7c2e11:
db 0Fh,028h,03Dh ; movaps xmm7, xmmword ptr [0x8de6c0]
dd offset unk_8de6c0
mulps xmm7, xmm0
cvtps2pi mm3, xmm7
movhlps xmm7, xmm7
cvtps2pi mm4, xmm7
movaps xmm7, xmm1
db 0Fh,0C2h,03Dh ; cmpleps xmm7, xmmword ptr [0x8de6b0]
dd offset unk_8de6b0
db 02h
movmskps eax, xmm7
cmp eax, 0Fh
jne short loc_7c2e85
movq mm1, mm4
cvtpi2ps xmm1, mm1
db 0Fh,028h,03Dh ; movaps xmm7, xmmword ptr [0x8de6a0]
dd offset unk_8de6a0
movlhps xmm1, xmm1
movq mm0, mm3
cvtpi2ps xmm1, mm0
pslld mm0, 01Fh
pslld mm1, 01Fh
movq qword ptr [edx + 010h], mm0
movq qword ptr [edx + 018h], mm1
emms
mulps xmm7, xmm1
subps xmm0, xmm7
db 0Fh,028h,03Dh ; movaps xmm7, xmmword ptr [0x8de690]
dd offset unk_8de690
mulps xmm7, xmm1
subps xmm0, xmm7
db 0Fh,059h,0Dh ; mulps xmm1, xmmword ptr [0x8de680]
dd offset unk_8de680
subps xmm0, xmm1
db 0Fh,028h,07Ah,010h ; movaps xmm7, xmmword ptr [edx + 0x10]
jmp near ptr loc_7c2de5
loc_7c2e85:
movq mm0, mm3
movq qword ptr [edx + 020h], mm0
movq mm1, mm4
movq qword ptr [edx + 028h], mm1
pslld mm0, 01Fh
lea eax, [edx]
pslld mm1, 01Fh
movq qword ptr [edx + 010h], mm0
movq qword ptr [edx + 018h], mm1
emms
fld qword ptr ds:[unk_8de670]
fild dword ptr [edx + 020h]
fmul st(0), st(1)
fld dword ptr [eax]
fsubrp st(1), st(0)
fstp dword ptr [edx + 030h]
fild dword ptr [edx + 024h]
fmul st(0), st(1)
fld dword ptr [eax + 4]
fsubrp st(1), st(0)
fstp dword ptr [edx + 034h]
fild dword ptr [edx + 028h]
fmul st(0), st(1)
fld dword ptr [eax + 8]
fsubrp st(1), st(0)
fstp dword ptr [edx + 038h]
fild dword ptr [edx + 02Ch]
fmulp st(1), st(0)
fld dword ptr [eax + 0Ch]
fsubrp st(1), st(0)
db 0Fh,028h,07Ah,010h ; movaps xmm7, xmmword ptr [edx + 0x10]
fstp dword ptr [edx + 03Ch]
db 0Fh,028h,042h,030h ; movaps xmm0, xmmword ptr [edx + 0x30]
jmp near ptr loc_7c2de5
loc_7c2eed:
ret 010h
.text ends
end
