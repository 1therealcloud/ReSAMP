.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8de470:byte
extern unk_8de480:byte
extern unk_8de490:byte
extern unk_8de4a0:byte
extern unk_8de4b0:byte
extern unk_c97030:byte
extern unk_c97040:byte
extern unk_c97050:byte
public sub_7ba36d
public loc_7ba3e9
public loc_7ba3f0
public loc_7ba417
public loc_7ba41e
public loc_7ba453
public loc_7ba501
public loc_7ba52e
.text segment byte public use32 'CODE'
sub_7ba36d:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 020h
mov eax, dword ptr [ebp + 010h]
db 0Fh,010h,020h ; movups xmm4, xmmword ptr [eax]
db 0Fh,028h,05h ; movaps xmm0, xmmword ptr [0x8de4b0]
dd offset unk_8de4b0
movaps xmm3, xmm4
andps xmm3, xmm0
db 0Fh,028h,044h,024h,010h ; movaps xmm0, xmmword ptr [esp + 0x10]
mulps xmm3, xmm3
movhlps xmm0, xmm3
addps xmm3, xmm0
xor eax, eax
movaps xmm0, xmm3
shufps xmm0, xmm3, 1
movaps xmm1, xmm0
db 0Fh,028h,044h,024h,010h ; movaps xmm0, xmmword ptr [esp + 0x10]
db 0Fh,057h,044h,024h,010h ; xorps xmm0, xmmword ptr [esp + 0x10]
inc eax
xor edx, edx
addss xmm1, xmm3
mov ecx, eax
comiss xmm1, xmm0
cmove edx, ecx
cmp edx, eax
je near ptr loc_7ba453
test byte ptr ds:[unk_c97050], al
jne short loc_7ba3e9
or dword ptr ds:[unk_c97050], eax
mov dword ptr [esp + 0Ch], 03F000000h
movss xmm2, dword ptr [esp + 0Ch]
db 0Fh,029h,015h ; movaps xmmword ptr [0xc97040], xmm2
dd offset unk_c97040
jmp short loc_7ba3f0
loc_7ba3e9:
db 0Fh,028h,015h ; movaps xmm2, xmmword ptr [0xc97040]
dd offset unk_c97040
loc_7ba3f0:
test byte ptr ds:[unk_c97050], 2
jne short loc_7ba417
or dword ptr ds:[unk_c97050], 2
mov dword ptr [esp + 0Ch], 040400000h
movss xmm0, dword ptr [esp + 0Ch]
db 0Fh,029h,05h ; movaps xmmword ptr [0xc97030], xmm0
dd offset unk_c97030
jmp short loc_7ba41e
loc_7ba417:
db 0Fh,028h,05h ; movaps xmm0, xmmword ptr [0xc97030]
dd offset unk_c97030
loc_7ba41e:
db 0Fh,029h,04Ch,024h,010h ; movaps xmmword ptr [esp + 0x10], xmm1
rsqrtss xmm5, xmm1
movss dword ptr [esp + 010h], xmm5
db 0Fh,028h,06Ch,024h,010h ; movaps xmm5, xmmword ptr [esp + 0x10]
mulss xmm1, xmm5
mulss xmm1, xmm5
subss xmm0, xmm1
mulss xmm2, xmm5
mulss xmm2, xmm0
movaps xmm0, xmm2
shufps xmm0, xmm2, 0
mulps xmm4, xmm0
movaps xmm1, xmm4
loc_7ba453:
mov eax, dword ptr [ebp + 0Ch]
db 0Fh,010h,010h ; movups xmm2, xmmword ptr [eax]
mov eax, dword ptr [ebp + 8]
test al, 0Fh
movaps xmm0, xmm1
mulps xmm0, xmm2
movhlps xmm3, xmm0
addps xmm0, xmm3
movaps xmm3, xmm0
shufps xmm3, xmm0, 1
addss xmm0, xmm3
db 0Fh,028h,01Dh ; movaps xmm3, xmmword ptr [0x8de470]
dd offset unk_8de470
xorps xmm1, xmm3
movaps xmm4, xmm2
shufps xmm0, xmm0, 0
movaps xmm3, xmm1
shufps xmm3, xmm1, 0
mulps xmm4, xmm3
movaps xmm3, xmm4
db 0Fh,028h,025h ; movaps xmm4, xmmword ptr [0x8de480]
dd offset unk_8de480
movaps xmm5, xmm0
andps xmm5, xmm4
movaps xmm6, xmm2
movaps xmm4, xmm1
shufps xmm4, xmm1, 055h
mulps xmm6, xmm4
movaps xmm4, xmm6
addps xmm4, xmm5
db 0Fh,028h,02Dh ; movaps xmm5, xmmword ptr [0x8de490]
dd offset unk_8de490
movaps xmm6, xmm0
andps xmm6, xmm5
movaps xmm7, xmm2
movaps xmm5, xmm1
shufps xmm5, xmm1, 0AAh
mulps xmm7, xmm5
movaps xmm5, xmm7
addps xmm5, xmm6
db 0Fh,028h,035h ; movaps xmm6, xmmword ptr [0x8de4a0]
dd offset unk_8de4a0
addss xmm3, xmm0
andps xmm0, xmm6
movaps xmm6, xmm1
shufps xmm6, xmm1, 0FFh
mulps xmm2, xmm6
addps xmm2, xmm0
jne short loc_7ba501
db 0Fh,029h,018h ; movaps xmmword ptr [eax], xmm3
db 0Fh,029h,060h,010h ; movaps xmmword ptr [eax + 0x10], xmm4
db 0Fh,029h,068h,020h ; movaps xmmword ptr [eax + 0x20], xmm5
db 0Fh,029h,050h,030h ; movaps xmmword ptr [eax + 0x30], xmm2
jmp short loc_7ba52e
loc_7ba501:
movlps qword ptr [eax], xmm3
lea ecx, [eax + 8]
movhps qword ptr [ecx], xmm3
lea ecx, [eax + 010h]
movlps qword ptr [ecx], xmm4
lea ecx, [eax + 018h]
movhps qword ptr [ecx], xmm4
lea ecx, [eax + 020h]
movlps qword ptr [ecx], xmm5
lea ecx, [eax + 028h]
movhps qword ptr [ecx], xmm5
lea ecx, [eax + 030h]
movlps qword ptr [ecx], xmm2
lea ecx, [eax + 038h]
movhps qword ptr [ecx], xmm2
loc_7ba52e:
mov esp, ebp
pop ebp
ret 0Ch
.text ends
end
