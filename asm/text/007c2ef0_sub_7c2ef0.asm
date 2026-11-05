.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8de740:byte
extern unk_8de750:byte
extern unk_8de760:byte
extern unk_8de770:byte
extern unk_8de780:byte
extern unk_8de790:byte
extern unk_8de7a0:byte
extern unk_8de7b0:byte
extern unk_8de7c0:byte
extern unk_8de7d0:byte
extern unk_8de7e0:byte
extern unk_8de7f0:byte
extern unk_8de800:byte
public sub_7c2ef0
.text segment byte public use32 'CODE'
sub_7c2ef0:
movaps xmm1, xmm0
movaps xmm6, xmm0
db 0Fh,054h,05h ; andps xmm0, xmmword ptr [0x8de800]
dd offset unk_8de800
db 0Fh,054h,0Dh ; andps xmm1, xmmword ptr [0x8de7f0]
dd offset unk_8de7f0
movaps xmm2, xmm0
db 0Fh,059h,05h ; mulps xmm0, xmmword ptr [0x8de7e0]
dd offset unk_8de7e0
db 0Fh,028h,025h ; movaps xmm4, xmmword ptr [0x8de7d0]
dd offset unk_8de7d0
mov edx, esp
add edx, -040h
and edx, 0FFFFFFF0h
db 0Fh,058h,05h ; addps xmm0, xmmword ptr [0x8de7c0]
dd offset unk_8de7c0
movaps xmm3, xmm0
db 0Fh,05Ch,05h ; subps xmm0, xmmword ptr [0x8de7c0]
dd offset unk_8de7c0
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
db 0Fh,054h,01Dh ; andps xmm3, xmmword ptr [0x8de7b0]
dd offset unk_8de7b0
movaps xmm0, xmm3
movaps xmm7, xmm3
db 0Fh,054h,05h ; andps xmm0, xmmword ptr [0x8de7a0]
dd offset unk_8de7a0
db 0Fh,029h,02h ; movaps xmmword ptr [edx], xmm0
db 0Fh,029h,05Ah,010h ; movaps xmmword ptr [edx + 0x10], xmm3
db 0Fh,029h,07Ah,020h ; movaps xmmword ptr [edx + 0x20], xmm7
mov eax, dword ptr [edx + 010h]
sub eax, dword ptr [edx]
and eax, dword ptr ds:[unk_8de790]
shl eax, 01Eh
mov dword ptr [edx + 010h], eax
mov eax, dword ptr [edx + 014h]
sub eax, dword ptr [edx + 4]
and eax, dword ptr ds:[unk_8de790]
shl eax, 01Eh
mov dword ptr [edx + 014h], eax
mov eax, dword ptr [edx + 018h]
sub eax, dword ptr [edx + 8]
and eax, dword ptr ds:[unk_8de790]
shl eax, 01Eh
mov dword ptr [edx + 018h], eax
mov eax, dword ptr [edx + 01Ch]
sub eax, dword ptr [edx + 0Ch]
and eax, dword ptr ds:[unk_8de790]
shl eax, 01Eh
mov dword ptr [edx + 01Ch], eax
mov eax, dword ptr [edx + 020h]
add eax, dword ptr [edx]
and eax, dword ptr ds:[unk_8de790]
shl eax, 01Eh
mov dword ptr [edx + 020h], eax
mov eax, dword ptr [edx + 024h]
add eax, dword ptr [edx + 4]
and eax, dword ptr ds:[unk_8de790]
shl eax, 01Eh
mov dword ptr [edx + 024h], eax
mov eax, dword ptr [edx + 028h]
add eax, dword ptr [edx + 8]
and eax, dword ptr ds:[unk_8de790]
shl eax, 01Eh
mov dword ptr [edx + 028h], eax
mov eax, dword ptr [edx + 02Ch]
add eax, dword ptr [edx + 0Ch]
and eax, dword ptr ds:[unk_8de790]
shl eax, 01Eh
mov dword ptr [edx + 02Ch], eax
mov eax, dword ptr [edx]
shl eax, 01Eh
mov dword ptr [edx], eax
mov eax, dword ptr [edx + 4]
shl eax, 01Eh
mov dword ptr [edx + 4], eax
mov eax, dword ptr [edx + 8]
shl eax, 01Eh
mov dword ptr [edx + 8], eax
mov eax, dword ptr [edx + 0Ch]
shl eax, 01Eh
mov dword ptr [edx + 0Ch], eax
db 0Fh,028h,05Ah,010h ; movaps xmm3, xmmword ptr [edx + 0x10]
db 0Fh,028h,07Ah,020h ; movaps xmm7, xmmword ptr [edx + 0x20]
db 0Fh,028h,02h ; movaps xmm0, xmmword ptr [edx]
xorps xmm3, xmm1
xorps xmm1, xmm1
cmpneqps xmm0, xmm1
db 0Fh,028h,02Dh ; movaps xmm5, xmmword ptr [0x8de780]
dd offset unk_8de780
mulps xmm5, xmm4
db 0Fh,058h,02Dh ; addps xmm5, xmmword ptr [0x8de770]
dd offset unk_8de770
mulps xmm5, xmm4
db 0Fh,058h,02Dh ; addps xmm5, xmmword ptr [0x8de760]
dd offset unk_8de760
mulps xmm5, xmm4
db 0Fh,058h,02Dh ; addps xmm5, xmmword ptr [0x8de750]
dd offset unk_8de750
unpcklps xmm2, xmm4
mulps xmm5, xmm2
db 0Fh,058h,02Dh ; addps xmm5, xmmword ptr [0x8de740]
dd offset unk_8de740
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
