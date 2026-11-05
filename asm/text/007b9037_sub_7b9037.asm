.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8de340:byte
extern unk_8de350:byte
extern unk_8de360:byte
extern unk_8de370:byte
extern unk_8de380:byte
extern unk_8de390:byte
extern unk_8de3a0:byte
public sub_7b9037
public loc_7b90d8
.text segment byte public use32 'CODE'
sub_7b9037:
push ecx
pxor xmm7, xmm7
db 066h,0Fh,06Fh,0Dh ; movdqa xmm1, xmmword ptr [0x8de360]
dd offset unk_8de360
db 066h,0Fh,06Fh,015h ; movdqa xmm2, xmmword ptr [0x8de370]
dd offset unk_8de370
pand xmm1, xmm0
movdqa xmm3, xmm1
pand xmm2, xmm0
db 066h,0Fh,0DBh,05h ; pand xmm0, xmmword ptr [0x8de350]
dd offset unk_8de350
pcmpeqw xmm3, xmm7
pmovmskb ecx, xmm3
test ecx, ecx
je short loc_7b90d8
db 066h,0Fh,0DFh,01Dh ; pandn xmm3, xmmword ptr [0x8de340]
dd offset unk_8de340
por xmm2, xmm3
db 066h,0Fh,0EEh,0Dh ; pmaxsw xmm1, xmmword ptr [0x8de380]
dd offset unk_8de380
db 066h,0Fh,06Fh,025h ; movdqa xmm4, xmmword ptr [0x8de390]
dd offset unk_8de390
movdqa xmm3, xmm1
punpcklwd xmm1, xmm7
punpckhwd xmm3, xmm7
movdqa xmm5, xmm7
punpcklwd xmm5, xmm0
punpckhwd xmm7, xmm0
paddd xmm1, xmm4
paddd xmm3, xmm4
pslld xmm1, 0Dh
pslld xmm3, 0Dh
por xmm1, xmm5
por xmm3, xmm7
pxor xmm5, xmm5
movdqa xmm7, xmm2
punpcklwd xmm2, xmm5
punpckhwd xmm7, xmm5
cvtdq2ps xmm0, xmm2
cvtdq2ps xmm2, xmm7
mulps xmm0, xmm1
mulps xmm3, xmm2
pop ecx
ret
loc_7b90d8:
db 066h,0Fh,06Fh,035h ; movdqa xmm6, xmmword ptr [0x8de3a0]
dd offset unk_8de3a0
movdqa xmm5, xmm7
punpcklwd xmm5, xmm0
punpckhwd xmm7, xmm0
movdqa xmm3, xmm1
punpcklwd xmm1, xmm7
punpckhwd xmm3, xmm7
paddd xmm1, xmm6
paddd xmm3, xmm6
movdqa xmm0, xmm2
punpcklwd xmm0, xmm7
punpckhwd xmm2, xmm7
por xmm0, xmm1
por xmm3, xmm2
pslld xmm0, 0Dh
pslld xmm3, 0Dh
por xmm0, xmm5
por xmm3, xmm7
pop ecx
ret
.text ends
end
