.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b6b3a
public loc_7b6dab
public loc_7b6db6
public loc_7b6e30
.text segment byte public use32 'CODE'
sub_7b6b3a:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 090h
mov eax, dword ptr [ebp + 010h]
db 0Fh,028h,054h,024h,030h ; movaps xmm2, xmmword ptr [esp + 0x30]
movlps xmm2, qword ptr [eax]
db 0Fh,028h,04Ch,024h,070h ; movaps xmm1, xmmword ptr [esp + 0x70]
lea ecx, [eax + 010h]
movhps xmm2, qword ptr [ecx]
lea edx, [eax + 020h]
movlps xmm1, qword ptr [edx]
movaps xmm0, xmm2
lea ecx, [eax + 030h]
movhps xmm1, qword ptr [ecx]
shufps xmm0, xmm1, 088h
shufps xmm1, xmm2, 0DDh
lea edx, [eax + 8]
movlps xmm2, qword ptr [edx]
movaps xmm3, xmm2
db 0Fh,028h,054h,024h,070h ; movaps xmm2, xmmword ptr [esp + 0x70]
lea ecx, [eax + 018h]
movhps xmm3, qword ptr [ecx]
movaps xmm5, xmm3
lea ecx, [eax + 038h]
add eax, 028h
movlps xmm2, qword ptr [eax]
movhps xmm2, qword ptr [ecx]
shufps xmm5, xmm2, 088h
shufps xmm2, xmm3, 0DDh
movaps xmm3, xmm5
mulps xmm3, xmm2
shufps xmm3, xmm3, 0B1h
movaps xmm4, xmm1
mulps xmm4, xmm3
db 0Fh,029h,064h,024h,050h ; movaps xmmword ptr [esp + 0x50], xmm4
movaps xmm4, xmm3
shufps xmm4, xmm3, 04Eh
movaps xmm6, xmm0
mulps xmm6, xmm3
movaps xmm3, xmm1
mulps xmm3, xmm4
db 0Fh,05Ch,05Ch,024h,050h ; subps xmm3, xmmword ptr [esp + 0x50]
movaps xmm7, xmm0
mulps xmm7, xmm4
movaps xmm4, xmm7
subps xmm4, xmm6
db 0Fh,029h,064h,024h,010h ; movaps xmmword ptr [esp + 0x10], xmm4
movaps xmm6, xmm1
mulps xmm6, xmm5
shufps xmm6, xmm6, 0B1h
movaps xmm7, xmm0
mulps xmm7, xmm6
db 0Fh,029h,07Ch,024h,040h ; movaps xmmword ptr [esp + 0x40], xmm7
movaps xmm4, xmm2
mulps xmm4, xmm6
shufps xmm6, xmm6, 04Eh
movaps xmm7, xmm2
mulps xmm7, xmm6
db 0Fh,029h,07Ch,024h,060h ; movaps xmmword ptr [esp + 0x60], xmm7
movaps xmm7, xmm0
mulps xmm7, xmm6
movaps xmm6, xmm7
db 0Fh,05Ch,074h,024h,040h ; subps xmm6, xmmword ptr [esp + 0x40]
db 0Fh,029h,074h,024h,040h ; movaps xmmword ptr [esp + 0x40], xmm6
movaps xmm6, xmm1
shufps xmm6, xmm1, 04Eh
mulps xmm6, xmm2
shufps xmm6, xmm6, 0B1h
shufps xmm5, xmm5, 04Eh
movaps xmm7, xmm5
mulps xmm7, xmm6
db 0Fh,029h,07Ch,024h,020h ; movaps xmmword ptr [esp + 0x20], xmm7
addps xmm4, xmm3
db 0Fh,05Ch,064h,024h,060h ; subps xmm4, xmmword ptr [esp + 0x60]
db 0Fh,028h,05Ch,024h,020h ; movaps xmm3, xmmword ptr [esp + 0x20]
movaps xmm7, xmm0
mulps xmm7, xmm6
db 0Fh,029h,07Ch,024h,00h ; movaps xmmword ptr [esp], xmm7
shufps xmm6, xmm6, 04Eh
movaps xmm7, xmm5
mulps xmm7, xmm6
addps xmm3, xmm4
db 0Fh,029h,074h,024h,030h ; movaps xmmword ptr [esp + 0x30], xmm6
subps xmm3, xmm7
db 0Fh,029h,05Ch,024h,050h ; movaps xmmword ptr [esp + 0x50], xmm3
movaps xmm7, xmm2
movaps xmm3, xmm0
db 0Fh,059h,05Ch,024h,030h ; mulps xmm3, xmmword ptr [esp + 0x30]
db 0Fh,05Ch,05Ch,024h,00h ; subps xmm3, xmmword ptr [esp]
db 0Fh,029h,05Ch,024h,00h ; movaps xmmword ptr [esp], xmm3
movaps xmm3, xmm2
movaps xmm6, xmm0
mulps xmm6, xmm1
shufps xmm6, xmm6, 0B1h
mulps xmm3, xmm6
movaps xmm4, xmm5
mulps xmm4, xmm6
shufps xmm6, xmm6, 04Eh
mulps xmm7, xmm6
db 0Fh,029h,07Ch,024h,020h ; movaps xmmword ptr [esp + 0x20], xmm7
movaps xmm7, xmm5
mulps xmm7, xmm6
db 0Fh,029h,07Ch,024h,070h ; movaps xmmword ptr [esp + 0x70], xmm7
movaps xmm6, xmm0
mulps xmm6, xmm2
shufps xmm6, xmm6, 0B1h
movaps xmm7, xmm5
mulps xmm7, xmm6
db 0Fh,029h,07Ch,024h,030h ; movaps xmmword ptr [esp + 0x30], xmm7
movaps xmm7, xmm1
mulps xmm7, xmm6
shufps xmm6, xmm6, 04Eh
db 0Fh,029h,07Ch,024h,060h ; movaps xmmword ptr [esp + 0x60], xmm7
movaps xmm7, xmm5
mulps xmm7, xmm6
db 0Fh,029h,0BCh,024h,080h,00h,00h,00h ; movaps xmmword ptr [esp + 0x80], xmm7
movaps xmm7, xmm1
mulps xmm7, xmm6
db 0Fh,028h,074h,024h,00h ; movaps xmm6, xmmword ptr [esp]
db 0Fh,0C6h,074h,024h,00h,04Eh ; shufps xmm6, xmmword ptr [esp], 0x4e
addps xmm3, xmm6
movaps xmm6, xmm3
db 0Fh,028h,05Ch,024h,020h ; movaps xmm3, xmmword ptr [esp + 0x20]
subps xmm3, xmm6
movaps xmm6, xmm3
db 0Fh,028h,05Ch,024h,060h ; movaps xmm3, xmmword ptr [esp + 0x60]
addps xmm3, xmm6
subps xmm3, xmm7
db 0Fh,029h,05Ch,024h,00h ; movaps xmmword ptr [esp], xmm3
movaps xmm3, xmm0
db 0Fh,059h,044h,024h,050h ; mulps xmm0, xmmword ptr [esp + 0x50]
mulps xmm3, xmm5
movaps xmm5, xmm3
shufps xmm5, xmm3, 0B1h
movaps xmm3, xmm2
movaps xmm6, xmm1
mulps xmm3, xmm5
mulps xmm6, xmm5
shufps xmm5, xmm5, 04Eh
mulps xmm2, xmm5
db 0Fh,029h,074h,024h,020h ; movaps xmmword ptr [esp + 0x20], xmm6
movaps xmm6, xmm2
db 0Fh,028h,054h,024h,010h ; movaps xmm2, xmmword ptr [esp + 0x10]
db 0Fh,0C6h,054h,024h,010h,04Eh ; shufps xmm2, xmmword ptr [esp + 0x10], 0x4e
db 0Fh,05Ch,054h,024h,030h ; subps xmm2, xmmword ptr [esp + 0x30]
movaps xmm7, xmm2
db 0Fh,028h,094h,024h,080h,00h,00h,00h ; movaps xmm2, xmmword ptr [esp + 0x80]
addps xmm2, xmm7
addps xmm3, xmm2
db 0Fh,028h,054h,024h,040h ; movaps xmm2, xmmword ptr [esp + 0x40]
db 0Fh,0C6h,054h,024h,040h,04Eh ; shufps xmm2, xmmword ptr [esp + 0x40], 0x4e
subps xmm4, xmm2
db 0Fh,05Ch,064h,024h,070h ; subps xmm4, xmmword ptr [esp + 0x70]
db 0Fh,05Ch,064h,024h,020h ; subps xmm4, xmmword ptr [esp + 0x20]
movaps xmm2, xmm0
shufps xmm2, xmm0, 04Eh
addps xmm2, xmm0
movaps xmm0, xmm2
shufps xmm0, xmm2, 0B1h
mulps xmm1, xmm5
addss xmm0, xmm2
subps xmm3, xmm6
addps xmm1, xmm4
xorps xmm2, xmm2
xor eax, eax
inc eax
xor ecx, ecx
comiss xmm0, xmm2
cmove ecx, eax
test ecx, ecx
je short loc_7b6dab
xor eax, eax
jmp near ptr loc_7b6e30
loc_7b6dab:
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je short loc_7b6db6
movss dword ptr [eax], xmm0
loc_7b6db6:
mov eax, dword ptr [ebp + 8]
db 0Fh,029h,044h,024h,010h ; movaps xmmword ptr [esp + 0x10], xmm0
rcpss xmm2, xmm0
movss dword ptr [esp + 010h], xmm2
db 0Fh,028h,054h,024h,010h ; movaps xmm2, xmmword ptr [esp + 0x10]
movaps xmm4, xmm2
mulss xmm4, xmm2
mulss xmm0, xmm4
movaps xmm4, xmm0
movaps xmm0, xmm2
addss xmm0, xmm2
subss xmm0, xmm4
shufps xmm0, xmm0, 0
movaps xmm2, xmm0
db 0Fh,059h,054h,024h,050h ; mulps xmm2, xmmword ptr [esp + 0x50]
movlps qword ptr [eax], xmm2
lea ecx, [eax + 8]
movhps qword ptr [ecx], xmm2
movaps xmm2, xmm0
mulps xmm2, xmm3
lea ecx, [eax + 010h]
movlps qword ptr [ecx], xmm2
lea ecx, [eax + 018h]
movhps qword ptr [ecx], xmm2
movaps xmm2, xmm0
db 0Fh,059h,054h,024h,00h ; mulps xmm2, xmmword ptr [esp]
lea ecx, [eax + 020h]
movlps qword ptr [ecx], xmm2
lea ecx, [eax + 028h]
movhps qword ptr [ecx], xmm2
lea ecx, [eax + 030h]
mulps xmm0, xmm1
movlps qword ptr [ecx], xmm0
lea ecx, [eax + 038h]
movhps qword ptr [ecx], xmm0
loc_7b6e30:
mov esp, ebp
pop ebp
ret 0Ch
.text ends
end
