.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_882970:byte
extern unk_882980:byte
extern unk_882990:byte
extern unk_8829a0:byte
extern unk_8829c0:byte
extern unk_8829d0:byte
extern unk_8829e0:byte
extern unk_8829f0:byte
extern unk_882a00:byte
extern unk_882a10:byte
extern unk_882a20:byte
extern unk_882a30:byte
public sub_7c2aae
public loc_7c2b52
public loc_7c2bea
public loc_7c2c9e
.text segment byte public use32 'CODE'
sub_7c2aae:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 8]
db 0Fh,028h,018h ; movaps xmm3, xmmword ptr [eax]
db 0Fh,028h,05h ; movaps xmm0, xmmword ptr [0x882970]
dd offset unk_882970
movaps xmm5, xmm0
andps xmm0, xmm3
movaps xmm2, xmm0
db 0Fh,028h,05h ; movaps xmm0, xmmword ptr [0x8829c0]
dd offset unk_8829c0
movaps xmm1, xmm2
cmpleps xmm1, xmm0
and esp, 0FFFFFFF0h
movmskps eax, xmm1
cmp eax, 0Fh
andnps xmm5, xmm3
jne short loc_7c2b52
db 0Fh,028h,025h ; movaps xmm4, xmmword ptr [0x882a10]
dd offset unk_882a10
mov eax, dword ptr [ebp + 0Ch]
movaps xmm1, xmm2
mulps xmm1, xmm2
db 0Fh,028h,015h ; movaps xmm2, xmmword ptr [0x882a30]
dd offset unk_882a30
movaps xmm0, xmm1
mulps xmm0, xmm1
mulps xmm2, xmm0
addps xmm4, xmm2
movaps xmm2, xmm0
mulps xmm2, xmm4
db 0Fh,028h,025h ; movaps xmm4, xmmword ptr [0x8829f0]
dd offset unk_8829f0
addps xmm4, xmm2
db 0Fh,028h,015h ; movaps xmm2, xmmword ptr [0x882a20]
dd offset unk_882a20
mulps xmm2, xmm0
mulps xmm1, xmm4
db 0Fh,028h,025h ; movaps xmm4, xmmword ptr [0x882a00]
dd offset unk_882a00
addps xmm4, xmm2
db 0Fh,028h,015h ; movaps xmm2, xmmword ptr [0x8829e0]
dd offset unk_8829e0
mulps xmm0, xmm4
addps xmm2, xmm0
db 0Fh,028h,05h ; movaps xmm0, xmmword ptr [0x882980]
dd offset unk_882980
addps xmm2, xmm1
mulps xmm2, xmm3
subps xmm0, xmm2
db 0Fh,029h,00h ; movaps xmmword ptr [eax], xmm0
jmp near ptr loc_7c2c9e
loc_7c2b52:
test eax, eax
db 0Fh,028h,025h ; movaps xmm4, xmmword ptr [0x8829d0]
dd offset unk_8829d0
cmpltps xmm3, xmm4
jne near ptr loc_7c2bea
db 0Fh,028h,0Dh ; movaps xmm1, xmmword ptr [0x8829a0]
dd offset unk_8829a0
db 0Fh,028h,035h ; movaps xmm6, xmmword ptr [0x882a10]
dd offset unk_882a10
subps xmm1, xmm2
mov eax, dword ptr [ebp + 0Ch]
mulps xmm0, xmm1
sqrtps xmm2, xmm0
movaps xmm4, xmm2
addps xmm4, xmm2
db 0Fh,028h,015h ; movaps xmm2, xmmword ptr [0x882a30]
dd offset unk_882a30
movaps xmm1, xmm0
mulps xmm1, xmm0
mulps xmm2, xmm1
addps xmm6, xmm2
movaps xmm2, xmm1
mulps xmm2, xmm6
db 0Fh,028h,035h ; movaps xmm6, xmmword ptr [0x8829f0]
dd offset unk_8829f0
addps xmm6, xmm2
db 0Fh,028h,015h ; movaps xmm2, xmmword ptr [0x882a20]
dd offset unk_882a20
mulps xmm2, xmm1
mulps xmm0, xmm6
db 0Fh,028h,035h ; movaps xmm6, xmmword ptr [0x882a00]
dd offset unk_882a00
addps xmm6, xmm2
db 0Fh,028h,015h ; movaps xmm2, xmmword ptr [0x8829e0]
dd offset unk_8829e0
mulps xmm1, xmm6
addps xmm2, xmm1
addps xmm2, xmm0
db 0Fh,028h,05h ; movaps xmm0, xmmword ptr [0x882990]
dd offset unk_882990
mulps xmm2, xmm4
orps xmm2, xmm5
andps xmm3, xmm0
addps xmm3, xmm2
db 0Fh,029h,018h ; movaps xmmword ptr [eax], xmm3
jmp near ptr loc_7c2c9e
loc_7c2bea:
db 0Fh,028h,025h ; movaps xmm4, xmmword ptr [0x8829a0]
dd offset unk_8829a0
db 0Fh,028h,035h ; movaps xmm6, xmmword ptr [0x882a30]
dd offset unk_882a30
db 0Fh,028h,03Dh ; movaps xmm7, xmmword ptr [0x882a10]
dd offset unk_882a10
subps xmm4, xmm2
mulps xmm0, xmm4
sqrtps xmm0, xmm0
movaps xmm4, xmm1
andnps xmm4, xmm0
movaps xmm0, xmm4
mov eax, dword ptr [ebp + 0Ch]
movaps xmm4, xmm1
andps xmm4, xmm2
orps xmm4, xmm0
movaps xmm2, xmm4
mulps xmm2, xmm4
movaps xmm0, xmm2
mulps xmm0, xmm2
mulps xmm6, xmm0
addps xmm7, xmm6
movaps xmm6, xmm0
mulps xmm6, xmm7
db 0Fh,028h,03Dh ; movaps xmm7, xmmword ptr [0x8829f0]
dd offset unk_8829f0
addps xmm7, xmm6
db 0Fh,028h,035h ; movaps xmm6, xmmword ptr [0x882a20]
dd offset unk_882a20
mulps xmm2, xmm7
db 0Fh,028h,03Dh ; movaps xmm7, xmmword ptr [0x882a00]
dd offset unk_882a00
mulps xmm6, xmm0
addps xmm7, xmm6
db 0Fh,028h,035h ; movaps xmm6, xmmword ptr [0x8829e0]
dd offset unk_8829e0
mulps xmm0, xmm7
addps xmm6, xmm0
movaps xmm0, xmm6
addps xmm0, xmm2
mulps xmm0, xmm4
db 0Fh,028h,025h ; movaps xmm4, xmmword ptr [0x882990]
dd offset unk_882990
movaps xmm2, xmm0
addps xmm2, xmm0
orps xmm2, xmm5
andps xmm3, xmm4
addps xmm3, xmm2
movaps xmm2, xmm1
andnps xmm2, xmm3
db 0Fh,028h,01Dh ; movaps xmm3, xmmword ptr [0x882980]
dd offset unk_882980
orps xmm0, xmm5
subps xmm3, xmm0
andps xmm1, xmm3
orps xmm1, xmm2
db 0Fh,029h,08h ; movaps xmmword ptr [eax], xmm1
loc_7c2c9e:
mov esp, ebp
pop ebp
ret 8
.text ends
end
