.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c2d95:near
extern sub_7c3267:near
extern unk_8828f0:byte
extern unk_882900:byte
extern unk_882910:byte
public sub_7ba674
public loc_7ba7a7
.text segment byte public use32 'CODE'
sub_7ba674:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 074h
push ebx
push esi
mov esi, dword ptr [ebp + 0Ch]
fld dword ptr [esi + 0Ch]
mov ecx, dword ptr [ebp + 014h]
push edi
mov edi, dword ptr [ebp + 010h]
fmul dword ptr [edi + 0Ch]
db 0Fh,028h,0Dh ; movaps xmm1, xmmword ptr [0x882910]
dd offset unk_882910
fld dword ptr [esi + 4]
db 0Fh,028h,02Dh ; movaps xmm5, xmmword ptr [0x882900]
dd offset unk_882900
fmul dword ptr [edi + 4]
lea ebx, [esi + 8]
lea eax, [edi + 8]
xorps xmm2, xmm2
faddp st(1), st(0)
xor edx, edx
fld dword ptr [esi]
mov dword ptr [esp + 01Ch], eax
fmul dword ptr [edi]
faddp st(1), st(0)
fld dword ptr [ebx]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
movss xmm0, dword ptr [esp + 018h]
movaps xmm3, xmm0
cmpltss xmm3, xmm2
movaps xmm2, xmm3
mov dword ptr [esp + 018h], ecx
movss xmm4, dword ptr [esp + 018h]
andps xmm2, xmm1
xor ecx, ecx
xorps xmm0, xmm2
movaps xmm1, xmm0
db 0Fh,028h,05h ; movaps xmm0, xmmword ptr [0x8828f0]
dd offset unk_8828f0
inc ecx
comiss xmm1, xmm5
movaps xmm3, xmm0
cmovb edx, ecx
test edx, edx
subss xmm3, xmm4
db 0Fh,029h,054h,024h,070h ; movaps xmmword ptr [esp + 0x70], xmm2
db 0Fh,029h,04Ch,024h,050h ; movaps xmmword ptr [esp + 0x50], xmm1
db 0Fh,029h,064h,024h,040h ; movaps xmmword ptr [esp + 0x40], xmm4
db 0Fh,029h,05Ch,024h,020h ; movaps xmmword ptr [esp + 0x20], xmm3
je near ptr loc_7ba7a7
mulss xmm1, xmm1
lea eax, [esp + 050h]
push eax
movaps xmm2, xmm1
shufps xmm2, xmm1, 0
lea eax, [esp + 034h]
subps xmm0, xmm2
sqrtps xmm0, xmm0
push eax
db 0Fh,029h,044h,024h,038h ; movaps xmmword ptr [esp + 0x38], xmm0
call near ptr sub_7c3267
db 0Fh,053h,054h,024h,030h ; rcpps xmm2, xmmword ptr [esp + 0x30]
movaps xmm1, xmm2
db 0Fh,059h,04Ch,024h,030h ; mulps xmm1, xmmword ptr [esp + 0x30]
mulps xmm1, xmm2
movaps xmm3, xmm2
addps xmm3, xmm2
subps xmm3, xmm1
movaps xmm1, xmm0
shufps xmm1, xmm0, 0
db 0Fh,028h,044h,024h,020h ; movaps xmm0, xmmword ptr [esp + 0x20]
db 0Fh,014h,044h,024h,040h ; unpcklps xmm0, xmmword ptr [esp + 0x40]
db 0Fh,029h,05Ch,024h,060h ; movaps xmmword ptr [esp + 0x60], xmm3
mulps xmm0, xmm1
call near ptr sub_7c2d95
db 0Fh,028h,04Ch,024h,060h ; movaps xmm1, xmmword ptr [esp + 0x60]
db 0Fh,028h,054h,024h,070h ; movaps xmm2, xmmword ptr [esp + 0x70]
mov eax, dword ptr [esp + 01Ch]
mulps xmm0, xmm1
db 0Fh,029h,044h,024h,020h ; movaps xmmword ptr [esp + 0x20], xmm0
db 0Fh,028h,044h,024h,020h ; movaps xmm0, xmmword ptr [esp + 0x20]
db 0Fh,0C6h,044h,024h,020h,055h ; shufps xmm0, xmmword ptr [esp + 0x20], 0x55
db 0Fh,028h,05Ch,024h,020h ; movaps xmm3, xmmword ptr [esp + 0x20]
db 0Fh,029h,044h,024h,040h ; movaps xmmword ptr [esp + 0x40], xmm0
db 0Fh,028h,064h,024h,040h ; movaps xmm4, xmmword ptr [esp + 0x40]
loc_7ba7a7:
db 0Fh,028h,04Ch,024h,070h ; movaps xmm1, xmmword ptr [esp + 0x70]
movlps xmm1, qword ptr [edi]
movhps xmm1, qword ptr [eax]
mov eax, dword ptr [ebp + 8]
xorps xmm4, xmm2
db 0Fh,028h,054h,024h,070h ; movaps xmm2, xmmword ptr [esp + 0x70]
movlps xmm2, qword ptr [esi]
movhps xmm2, qword ptr [ebx]
movaps xmm0, xmm4
shufps xmm0, xmm4, 0
mulps xmm1, xmm0
pop edi
movaps xmm0, xmm3
shufps xmm0, xmm3, 0
mulps xmm2, xmm0
pop esi
addps xmm2, xmm1
db 0Fh,011h,010h ; movups xmmword ptr [eax], xmm2
pop ebx
mov esp, ebp
pop ebp
ret 010h
.text ends
end
