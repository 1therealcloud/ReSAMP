.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8dea20:byte
extern unk_8dea30:byte
extern unk_8dea40:byte
extern unk_8dea50:byte
extern unk_8dea60:byte
extern unk_8dea70:byte
extern unk_8dea80:byte
extern unk_8dea90:byte
extern unk_8deaa0:byte
extern unk_8deab0:byte
extern unk_8deac0:byte
extern unk_8dead0:byte
extern unk_8deae0:byte
extern unk_8deaf0:byte
extern unk_8deb00:byte
extern unk_8deb10:byte
extern unk_8deb20:byte
extern unk_8deb30:byte
extern unk_8deb40:byte
extern unk_8deb50:byte
public sub_7c381f
.text segment byte public use32 'CODE'
sub_7c381f:
mov eax, dword ptr [esp + 4]
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
nop
movaps xmm1, xmm0
movaps xmm6, xmm0
db 066h,0Fh,0DBh,05h ; pand xmm0, xmmword ptr [0x8deb50]
dd offset unk_8deb50
db 066h,0Fh,0DBh,0Dh ; pand xmm1, xmmword ptr [0x8deb40]
dd offset unk_8deb40
movaps xmm2, xmm0
movaps xmm7, xmm0
db 0Fh,059h,05h ; mulps xmm0, xmmword ptr [0x8deb30]
dd offset unk_8deb30
db 0Fh,028h,025h ; movaps xmm4, xmmword ptr [0x8deb20]
dd offset unk_8deb20
db 0Fh,028h,02Dh ; movaps xmm5, xmmword ptr [0x8deb10]
dd offset unk_8deb10
db 0Fh,028h,035h ; movaps xmm6, xmmword ptr [0x8deb00]
dd offset unk_8deb00
db 0Fh,028h,03Dh ; movaps xmm7, xmmword ptr [0x8deaf0]
dd offset unk_8deaf0
db 0Fh,058h,05h ; addps xmm0, xmmword ptr [0x8deae0]
dd offset unk_8deae0
movaps xmm3, xmm0
db 0Fh,05Ch,05h ; subps xmm0, xmmword ptr [0x8deae0]
dd offset unk_8deae0
mulps xmm4, xmm0
mulps xmm5, xmm0
mulps xmm6, xmm0
mulps xmm7, xmm0
subps xmm2, xmm4
subps xmm2, xmm5
db 0Fh,028h,02Dh ; movaps xmm5, xmmword ptr [0x8dead0]
dd offset unk_8dead0
subps xmm2, xmm6
db 0Fh,028h,035h ; movaps xmm6, xmmword ptr [0x8deac0]
dd offset unk_8deac0
subps xmm2, xmm7
movaps xmm4, xmm2
mulps xmm4, xmm4
db 0Fh,054h,01Dh ; andps xmm3, xmmword ptr [0x8deab0]
dd offset unk_8deab0
movaps xmm0, xmm3
movaps xmm7, xmm3
db 0Fh,054h,05h ; andps xmm0, xmmword ptr [0x8deaa0]
dd offset unk_8deaa0
psubd xmm3, xmm0
paddd xmm7, xmm0
db 066h,0Fh,0DBh,01Dh ; pand xmm3, xmmword ptr [0x8dea90]
dd offset unk_8dea90
db 066h,0Fh,0DBh,03Dh ; pand xmm7, xmmword ptr [0x8dea90]
dd offset unk_8dea90
pslld xmm3, 01Eh
pslld xmm7, 01Eh
pxor xmm3, xmm1
pslld xmm0, 01Eh
pxor xmm1, xmm1
cmpneqps xmm0, xmm1
mulps xmm5, xmm4
mulps xmm6, xmm4
db 0Fh,058h,02Dh ; addps xmm5, xmmword ptr [0x8dea80]
dd offset unk_8dea80
db 0Fh,058h,035h ; addps xmm6, xmmword ptr [0x8dea70]
dd offset unk_8dea70
mulps xmm5, xmm4
mulps xmm6, xmm4
db 0Fh,058h,02Dh ; addps xmm5, xmmword ptr [0x8dea60]
dd offset unk_8dea60
db 0Fh,058h,035h ; addps xmm6, xmmword ptr [0x8dea50]
dd offset unk_8dea50
mulps xmm5, xmm4
mulps xmm6, xmm4
db 0Fh,058h,02Dh ; addps xmm5, xmmword ptr [0x8dea40]
dd offset unk_8dea40
db 0Fh,058h,035h ; addps xmm6, xmmword ptr [0x8dea30]
dd offset unk_8dea30
mulps xmm5, xmm2
mulps xmm6, xmm4
db 0Fh,058h,035h ; addps xmm6, xmmword ptr [0x8dea20]
dd offset unk_8dea20
movaps xmm1, xmm0
movaps xmm2, xmm0
andnps xmm1, xmm5
andps xmm2, xmm6
orps xmm1, xmm2
movaps xmm2, xmm0
andps xmm0, xmm5
andnps xmm2, xmm6
orps xmm0, xmm2
xorps xmm0, xmm7
xorps xmm1, xmm3
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
db 0Fh,029h,08h ; movaps xmmword ptr [eax], xmm1
db 0Fh,029h,02h ; movaps xmmword ptr [edx], xmm0
ret 0Ch
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
