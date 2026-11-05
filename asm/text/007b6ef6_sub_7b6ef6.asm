.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8de220:byte
extern unk_8de230:byte
public sub_7b6ef6
.text segment byte public use32 'CODE'
sub_7b6ef6:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 0Ch]
movss xmm0, dword ptr [eax]
movss xmm1, dword ptr [eax + 4]
movss xmm2, dword ptr [eax + 8]
movss xmm3, dword ptr [eax + 0Ch]
movss xmm4, xmm0
movss xmm5, xmm1
movss xmm6, xmm2
movss xmm7, xmm3
mulss xmm4, xmm0
mulss xmm5, xmm1
mulss xmm6, xmm2
addss xmm4, xmm5
mulss xmm7, xmm3
addss xmm6, xmm7
addss xmm4, xmm6
rsqrtss xmm5, xmm4
movss xmm6, xmm5
mulss xmm5, xmm5
mulss xmm4, xmm5
movss xmm5, dword ptr ds:[unk_8de230]
subss xmm5, xmm4
mulss xmm5, dword ptr ds:[unk_8de220]
mulss xmm5, xmm6
mov eax, dword ptr [ebp + 8]
mulss xmm0, xmm5
mulss xmm1, xmm5
movss dword ptr [eax], xmm0
mulss xmm2, xmm5
movss dword ptr [eax + 4], xmm1
mulss xmm3, xmm5
movss dword ptr [eax + 8], xmm2
movss dword ptr [eax + 0Ch], xmm3
mov eax, dword ptr [ebp + 8]
pop ebp
ret 8
.text ends
end
