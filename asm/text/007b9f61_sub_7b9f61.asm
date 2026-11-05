.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7b9f61
public loc_7b9fed
public loc_7ba069
.text segment byte public use32 'CODE'
sub_7b9f61:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 020h
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ecx]
mov dword ptr [esp + 0Ch], eax
movss xmm2, dword ptr [esp + 0Ch]
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 0Ch], eax
movss xmm3, dword ptr [esp + 0Ch]
mov eax, dword ptr [ecx + 8]
mov dword ptr [esp + 0Ch], eax
movss xmm4, dword ptr [esp + 0Ch]
movaps xmm0, xmm4
mulss xmm0, xmm4
movaps xmm1, xmm0
movaps xmm0, xmm3
mulss xmm0, xmm3
movaps xmm5, xmm2
xor eax, eax
mulss xmm5, xmm2
addss xmm5, xmm0
inc eax
movaps xmm0, xmm5
addss xmm0, xmm1
mov dword ptr [esp + 0Ch], 028800000h
movss xmm1, dword ptr [esp + 0Ch]
xor edx, edx
comiss xmm1, xmm0
cmova edx, eax
test edx, edx
mov eax, dword ptr [ebp + 8]
je short loc_7b9fed
xorps xmm0, xmm0
lea ecx, [eax + 4]
movss dword ptr [eax], xmm0
movss dword ptr [ecx], xmm0
lea ecx, [eax + 8]
movss dword ptr [ecx], xmm0
jmp short loc_7ba069
loc_7b9fed:
db 0Fh,029h,044h,024h,010h ; movaps xmmword ptr [esp + 0x10], xmm0
rsqrtss xmm1, xmm0
movss dword ptr [esp + 010h], xmm1
db 0Fh,028h,04Ch,024h,010h ; movaps xmm1, xmmword ptr [esp + 0x10]
mulss xmm0, xmm1
mulss xmm0, xmm1
mov dword ptr [esp + 0Ch], 040400000h
movss xmm5, dword ptr [esp + 0Ch]
subss xmm5, xmm0
mov dword ptr [esp + 0Ch], 03F000000h
movss xmm0, dword ptr [esp + 0Ch]
mulss xmm0, xmm1
mulss xmm0, xmm5
movaps xmm1, xmm0
mulss xmm1, xmm2
movss dword ptr [eax], xmm1
movaps xmm1, xmm0
mulss xmm1, xmm3
lea edx, [eax + 4]
movss dword ptr [edx], xmm1
movaps xmm1, xmm0
mulss xmm1, xmm4
lea edx, [eax + 8]
movss dword ptr [edx], xmm1
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [esp + 0Ch], ecx
movss xmm1, dword ptr [esp + 0Ch]
mulss xmm0, xmm1
loc_7ba069:
lea ecx, [eax + 0Ch]
movss dword ptr [ecx], xmm0
mov esp, ebp
pop ebp
ret 8
.text ends
end
