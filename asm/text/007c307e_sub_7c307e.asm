.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8de810:byte
extern unk_8de820:byte
extern unk_8de830:byte
extern unk_8de840:byte
extern unk_8de850:byte
extern unk_8de860:byte
extern unk_8de870:byte
extern unk_8de880:byte
extern unk_8de890:byte
extern unk_8de8a0:byte
extern unk_8de8b0:byte
extern unk_8de8c0:byte
extern unk_8de8d0:byte
extern unk_8de8e0:byte
extern unk_8de8f0:byte
extern unk_8de900:byte
extern unk_8de910:byte
extern unk_8de920:byte
extern unk_8de930:byte
extern unk_8de940:byte
public sub_7c307e
.text segment byte public use32 'CODE'
sub_7c307e:
mov eax, dword ptr [esp + 4]
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
nop
movaps xmm1, xmm0
movaps xmm6, xmm0
db 0Fh,054h,05h ; andps xmm0, xmmword ptr [0x8de940]
dd offset unk_8de940
db 0Fh,054h,0Dh ; andps xmm1, xmmword ptr [0x8de930]
dd offset unk_8de930
movaps xmm2, xmm0
movaps xmm7, xmm0
db 0Fh,059h,05h ; mulps xmm0, xmmword ptr [0x8de920]
dd offset unk_8de920
db 0Fh,028h,025h ; movaps xmm4, xmmword ptr [0x8de910]
dd offset unk_8de910
db 0Fh,028h,02Dh ; movaps xmm5, xmmword ptr [0x8de900]
dd offset unk_8de900
mov edx, esp
add edx, -040h
and edx, 0FFFFFFF0h
db 0Fh,028h,035h ; movaps xmm6, xmmword ptr [0x8de8f0]
dd offset unk_8de8f0
db 0Fh,028h,03Dh ; movaps xmm7, xmmword ptr [0x8de8e0]
dd offset unk_8de8e0
db 0Fh,058h,05h ; addps xmm0, xmmword ptr [0x8de8d0]
dd offset unk_8de8d0
movaps xmm3, xmm0
db 0Fh,05Ch,05h ; subps xmm0, xmmword ptr [0x8de8d0]
dd offset unk_8de8d0
mulps xmm4, xmm0
mulps xmm5, xmm0
mulps xmm6, xmm0
mulps xmm7, xmm0
subps xmm2, xmm4
subps xmm2, xmm5
db 0Fh,028h,02Dh ; movaps xmm5, xmmword ptr [0x8de8c0]
dd offset unk_8de8c0
subps xmm2, xmm6
db 0Fh,028h,035h ; movaps xmm6, xmmword ptr [0x8de8b0]
dd offset unk_8de8b0
subps xmm2, xmm7
movaps xmm4, xmm2
mulps xmm4, xmm4
db 0Fh,054h,01Dh ; andps xmm3, xmmword ptr [0x8de8a0]
dd offset unk_8de8a0
movaps xmm0, xmm3
movaps xmm7, xmm3
db 0Fh,054h,05h ; andps xmm0, xmmword ptr [0x8de890]
dd offset unk_8de890
db 0Fh,029h,02h ; movaps xmmword ptr [edx], xmm0
db 0Fh,029h,05Ah,010h ; movaps xmmword ptr [edx + 0x10], xmm3
db 0Fh,029h,07Ah,020h ; movaps xmmword ptr [edx + 0x20], xmm7
mov eax, dword ptr [edx + 010h]
sub eax, dword ptr [edx]
and eax, dword ptr ds:[unk_8de880]
shl eax, 01Eh
mov dword ptr [edx + 010h], eax
mov eax, dword ptr [edx + 014h]
sub eax, dword ptr [edx + 4]
and eax, dword ptr ds:[unk_8de880]
shl eax, 01Eh
mov dword ptr [edx + 014h], eax
mov eax, dword ptr [edx + 018h]
sub eax, dword ptr [edx + 8]
and eax, dword ptr ds:[unk_8de880]
shl eax, 01Eh
mov dword ptr [edx + 018h], eax
mov eax, dword ptr [edx + 01Ch]
sub eax, dword ptr [edx + 0Ch]
and eax, dword ptr ds:[unk_8de880]
shl eax, 01Eh
mov dword ptr [edx + 01Ch], eax
mov eax, dword ptr [edx + 020h]
add eax, dword ptr [edx]
and eax, dword ptr ds:[unk_8de880]
shl eax, 01Eh
mov dword ptr [edx + 020h], eax
mov eax, dword ptr [edx + 024h]
add eax, dword ptr [edx + 4]
and eax, dword ptr ds:[unk_8de880]
shl eax, 01Eh
mov dword ptr [edx + 024h], eax
mov eax, dword ptr [edx + 028h]
add eax, dword ptr [edx + 8]
and eax, dword ptr ds:[unk_8de880]
shl eax, 01Eh
mov dword ptr [edx + 028h], eax
mov eax, dword ptr [edx + 02Ch]
add eax, dword ptr [edx + 0Ch]
and eax, dword ptr ds:[unk_8de880]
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
mulps xmm5, xmm4
mulps xmm6, xmm4
db 0Fh,058h,02Dh ; addps xmm5, xmmword ptr [0x8de870]
dd offset unk_8de870
db 0Fh,058h,035h ; addps xmm6, xmmword ptr [0x8de860]
dd offset unk_8de860
mulps xmm5, xmm4
mulps xmm6, xmm4
db 0Fh,058h,02Dh ; addps xmm5, xmmword ptr [0x8de850]
dd offset unk_8de850
db 0Fh,058h,035h ; addps xmm6, xmmword ptr [0x8de840]
dd offset unk_8de840
mulps xmm5, xmm4
mulps xmm6, xmm4
db 0Fh,058h,02Dh ; addps xmm5, xmmword ptr [0x8de830]
dd offset unk_8de830
db 0Fh,058h,035h ; addps xmm6, xmmword ptr [0x8de820]
dd offset unk_8de820
mulps xmm5, xmm2
mulps xmm6, xmm4
db 0Fh,058h,035h ; addps xmm6, xmmword ptr [0x8de810]
dd offset unk_8de810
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
.text ends
end
