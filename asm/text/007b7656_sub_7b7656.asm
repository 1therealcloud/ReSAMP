.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b7656
public loc_7b7682
public loc_7b76c8
.text segment byte public use32 'CODE'
sub_7b7656:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 030h
mov eax, dword ptr [ebp + 8]
test al, 0Fh
jne short loc_7b7682
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
lea ecx, [eax + 010h]
db 0Fh,028h,039h ; movaps xmm7, xmmword ptr [ecx]
lea ecx, [eax + 020h]
add eax, 030h
db 0Fh,028h,010h ; movaps xmm2, xmmword ptr [eax]
db 0Fh,029h,044h,024h,010h ; movaps xmmword ptr [esp + 0x10], xmm0
db 0Fh,028h,01h ; movaps xmm0, xmmword ptr [ecx]
jmp short loc_7b76c8
loc_7b7682:
db 0Fh,028h,044h,024h,010h ; movaps xmm0, xmmword ptr [esp + 0x10]
movlps xmm0, qword ptr [eax]
db 0Fh,028h,07Ch,024h,020h ; movaps xmm7, xmmword ptr [esp + 0x20]
db 0Fh,028h,054h,024h,020h ; movaps xmm2, xmmword ptr [esp + 0x20]
lea ecx, [eax + 8]
movhps xmm0, qword ptr [ecx]
lea edx, [eax + 010h]
movlps xmm7, qword ptr [edx]
lea ecx, [eax + 018h]
movhps xmm7, qword ptr [ecx]
db 0Fh,029h,044h,024h,010h ; movaps xmmword ptr [esp + 0x10], xmm0
db 0Fh,028h,044h,024h,020h ; movaps xmm0, xmmword ptr [esp + 0x20]
lea ecx, [eax + 028h]
lea edx, [eax + 020h]
movlps xmm0, qword ptr [edx]
movhps xmm0, qword ptr [ecx]
lea ecx, [eax + 038h]
add eax, 030h
movlps xmm2, qword ptr [eax]
movhps xmm2, qword ptr [ecx]
loc_7b76c8:
shufps xmm0, xmm0, 039h
movaps xmm1, xmm0
mulps xmm1, xmm2
movaps xmm3, xmm0
shufps xmm2, xmm2, 04Eh
mulps xmm3, xmm2
shufps xmm2, xmm2, 039h
mulps xmm0, xmm2
movaps xmm2, xmm1
shufps xmm2, xmm1, 04Eh
db 0Fh,029h,044h,024h,020h ; movaps xmmword ptr [esp + 0x20], xmm0
movaps xmm4, xmm3
shufps xmm4, xmm3, 039h
movaps xmm5, xmm1
subps xmm4, xmm2
movaps xmm2, xmm0
shufps xmm2, xmm0, 04Eh
db 0Fh,05Ch,054h,024h,020h ; subps xmm2, xmmword ptr [esp + 0x20]
shufps xmm5, xmm1, 039h
movaps xmm6, xmm3
movaps xmm0, xmm7
shufps xmm0, xmm7, 039h
movaps xmm1, xmm0
shufps xmm1, xmm0, 039h
movaps xmm3, xmm1
shufps xmm3, xmm1, 039h
mulps xmm1, xmm2
mulps xmm0, xmm4
addps xmm0, xmm1
subps xmm6, xmm5
mulps xmm3, xmm6
addps xmm0, xmm3
db 0Fh,059h,044h,024h,010h ; mulps xmm0, xmmword ptr [esp + 0x10]
movaps xmm1, xmm0
movhlps xmm1, xmm0
addps xmm0, xmm1
movaps xmm1, xmm0
shufps xmm1, xmm0, 1
lea eax, [esp + 0Ch]
subss xmm0, xmm1
movss dword ptr [eax], xmm0
fld dword ptr [esp + 0Ch]
mov esp, ebp
pop ebp
ret 4
.text ends
end
