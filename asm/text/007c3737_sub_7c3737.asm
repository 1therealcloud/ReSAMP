.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8de950:byte
extern unk_8de960:byte
extern unk_8de970:byte
extern unk_8de980:byte
extern unk_8de990:byte
extern unk_8de9a0:byte
extern unk_8de9b0:byte
extern unk_8de9c0:byte
extern unk_8de9d0:byte
extern unk_8de9e0:byte
extern unk_8de9f0:byte
extern unk_8dea00:byte
extern unk_8dea10:byte
public sub_7c3737
.text segment byte public use32 'CODE'
sub_7c3737:
movaps xmm1, xmm0
db 066h,0Fh,0DBh,05h ; pand xmm0, xmmword ptr [0x8dea10]
dd offset unk_8dea10
db 066h,0Fh,0DBh,0Dh ; pand xmm1, xmmword ptr [0x8dea00]
dd offset unk_8dea00
movaps xmm2, xmm0
db 0Fh,059h,05h ; mulps xmm0, xmmword ptr [0x8de9f0]
dd offset unk_8de9f0
db 0Fh,028h,025h ; movaps xmm4, xmmword ptr [0x8de9e0]
dd offset unk_8de9e0
db 0Fh,058h,05h ; addps xmm0, xmmword ptr [0x8de9d0]
dd offset unk_8de9d0
movaps xmm3, xmm0
db 0Fh,05Ch,05h ; subps xmm0, xmmword ptr [0x8de9d0]
dd offset unk_8de9d0
mulps xmm4, xmm0
subps xmm2, xmm4
shufps xmm4, xmm4, 039h
subps xmm2, xmm4
shufps xmm4, xmm4, 039h
subps xmm2, xmm4
shufps xmm4, xmm4, 039h
subps xmm2, xmm4
movaps xmm4, xmm2
mulps xmm4, xmm4
db 0Fh,054h,01Dh ; andps xmm3, xmmword ptr [0x8de9c0]
dd offset unk_8de9c0
movaps xmm0, xmm3
movaps xmm7, xmm3
db 0Fh,054h,05h ; andps xmm0, xmmword ptr [0x8de9b0]
dd offset unk_8de9b0
psubd xmm3, xmm0
paddd xmm7, xmm0
db 066h,0Fh,0DBh,01Dh ; pand xmm3, xmmword ptr [0x8de9a0]
dd offset unk_8de9a0
db 066h,0Fh,0DBh,03Dh ; pand xmm7, xmmword ptr [0x8de9a0]
dd offset unk_8de9a0
pslld xmm3, 01Eh
pslld xmm7, 01Eh
pxor xmm3, xmm1
pslld xmm0, 01Eh
pxor xmm1, xmm1
cmpneqps xmm0, xmm1
db 0Fh,028h,02Dh ; movaps xmm5, xmmword ptr [0x8de990]
dd offset unk_8de990
mulps xmm5, xmm4
db 0Fh,058h,02Dh ; addps xmm5, xmmword ptr [0x8de980]
dd offset unk_8de980
mulps xmm5, xmm4
db 0Fh,058h,02Dh ; addps xmm5, xmmword ptr [0x8de970]
dd offset unk_8de970
mulps xmm5, xmm4
db 0Fh,058h,02Dh ; addps xmm5, xmmword ptr [0x8de960]
dd offset unk_8de960
unpcklps xmm2, xmm4
mulps xmm5, xmm2
db 0Fh,058h,02Dh ; addps xmm5, xmmword ptr [0x8de950]
dd offset unk_8de950
movaps xmm2, xmm0
andps xmm0, xmm5
andnps xmm2, xmm5
shufps xmm2, xmm2, 0B1h
orps xmm0, xmm2
unpcklps xmm7, xmm3
xorps xmm0, xmm7
ret 010h
.text ends
end
