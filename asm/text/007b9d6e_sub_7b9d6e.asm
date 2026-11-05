.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b9d6e
public loc_7b9dc3
public loc_7b9e2c
.text segment byte public use32 'CODE'
sub_7b9d6e:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 01Ch
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 010h]
test al, 0Fh
db 0Fh,028h,044h,024h,0Ch ; movaps xmm0, xmmword ptr [esp + 0xc]
movlps xmm0, qword ptr [ecx]
mov ecx, dword ptr [ecx + 8]
push esi
jne short loc_7b9dc3
db 0Fh,028h,050h,030h ; movaps xmm2, xmmword ptr [eax + 0x30]
db 0Fh,028h,058h,020h ; movaps xmm3, xmmword ptr [eax + 0x20]
mov dword ptr [esp + 0Ch], ecx
movss xmm1, dword ptr [esp + 0Ch]
shufps xmm1, xmm1, 0
mulps xmm3, xmm1
addps xmm3, xmm2
db 0Fh,028h,050h,010h ; movaps xmm2, xmmword ptr [eax + 0x10]
movaps xmm1, xmm0
shufps xmm1, xmm0, 055h
mulps xmm2, xmm1
movaps xmm1, xmm0
shufps xmm1, xmm0, 0
db 0Fh,028h,00h ; movaps xmm0, xmmword ptr [eax]
jmp short loc_7b9e2c
loc_7b9dc3:
db 0Fh,028h,04Ch,024h,010h ; movaps xmm1, xmmword ptr [esp + 0x10]
db 0Fh,028h,05Ch,024h,010h ; movaps xmm3, xmmword ptr [esp + 0x10]
lea edx, [eax + 038h]
lea esi, [eax + 030h]
movlps xmm1, qword ptr [esi]
movhps xmm1, qword ptr [edx]
movaps xmm2, xmm1
mov dword ptr [esp + 0Ch], ecx
movss xmm1, dword ptr [esp + 0Ch]
shufps xmm1, xmm1, 0
lea edx, [eax + 020h]
movlps xmm3, qword ptr [edx]
lea ecx, [eax + 028h]
movhps xmm3, qword ptr [ecx]
mulps xmm3, xmm1
addps xmm3, xmm2
db 0Fh,028h,054h,024h,010h ; movaps xmm2, xmmword ptr [esp + 0x10]
movaps xmm1, xmm0
shufps xmm1, xmm0, 055h
lea ecx, [eax + 018h]
lea edx, [eax + 010h]
movlps xmm2, qword ptr [edx]
movhps xmm2, qword ptr [ecx]
mulps xmm2, xmm1
movaps xmm1, xmm0
shufps xmm1, xmm0, 0
db 0Fh,028h,044h,024h,010h ; movaps xmm0, xmmword ptr [esp + 0x10]
movlps xmm0, qword ptr [eax]
lea ecx, [eax + 8]
movhps xmm0, qword ptr [ecx]
loc_7b9e2c:
mov eax, dword ptr [ebp + 8]
mulps xmm0, xmm1
addps xmm0, xmm2
addps xmm0, xmm3
rcpps xmm1, xmm0
movaps xmm2, xmm1
movaps xmm3, xmm1
mulps xmm2, xmm0
mulps xmm2, xmm1
addps xmm3, xmm1
movaps xmm1, xmm3
subps xmm1, xmm2
movaps xmm2, xmm1
shufps xmm2, xmm1, 0FFh
mulps xmm0, xmm2
movaps xmm1, xmm0
lea ecx, [eax + 8]
movhlps xmm1, xmm0
movlps qword ptr [eax], xmm0
movss dword ptr [ecx], xmm1
pop esi
mov esp, ebp
pop ebp
ret 0Ch
.text ends
end
