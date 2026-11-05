.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c97020:byte
public sub_7b752f
public loc_7b75cf
public loc_7b75d6
.text segment byte public use32 'CODE'
sub_7b752f:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 8]
mov dword ptr [ebp + 8], eax
mov eax, dword ptr [ebp + 0Ch]
db 0Fh,010h,00h ; movups xmm0, xmmword ptr [eax]
mov ecx, dword ptr [ebp + 010h]
movss xmm1, dword ptr [ecx + 8]
mov edx, dword ptr [ebp + 014h]
movhps xmm1, qword ptr [ecx]
movss xmm2, dword ptr [edx + 8]
movaps xmm4, xmm0
shufps xmm0, xmm0, 04Eh
movaps xmm3, xmm1
shufps xmm4, xmm4, 0FFh
movhps xmm2, qword ptr [edx]
mulps xmm3, xmm0
mulps xmm0, xmm2
movhlps xmm5, xmm3
movhlps xmm6, xmm0
addps xmm3, xmm5
addps xmm0, xmm6
shufps xmm5, xmm3, 055h
shufps xmm6, xmm0, 055h
addss xmm3, xmm5
addss xmm0, xmm6
movss xmm5, xmm3
subss xmm5, xmm0
addss xmm3, xmm4
comiss xmm5, dword ptr ds:[unk_c97020]
je short loc_7b75cf
rcpss xmm0, xmm5
movss xmm6, xmm0
addss xmm6, xmm6
mulss xmm5, xmm0
mulss xmm5, xmm0
subss xmm6, xmm5
mulss xmm3, xmm6
shufps xmm3, xmm3, 0
subps xmm2, xmm1
mulps xmm3, xmm2
mov eax, dword ptr [ebp + 8]
addps xmm1, xmm3
movhps qword ptr [eax], xmm1
movss dword ptr [eax + 8], xmm1
jmp short loc_7b75d6
loc_7b75cf:
mov dword ptr [ebp + 8], 0
loc_7b75d6:
mov eax, dword ptr [ebp + 8]
pop ebp
ret 010h
.text ends
end
