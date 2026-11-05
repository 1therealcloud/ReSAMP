.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7ba076
public loc_7ba0dc
public loc_7ba12f
.text segment byte public use32 'CODE'
sub_7ba076:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 020h
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 4]
mov dword ptr [esp + 0Ch], ecx
movss xmm2, dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], eax
movss xmm3, dword ptr [esp + 0Ch]
movaps xmm0, xmm3
mulss xmm0, xmm3
movaps xmm1, xmm0
xor eax, eax
movaps xmm0, xmm2
inc eax
xor ecx, ecx
mulss xmm0, xmm2
addss xmm0, xmm1
mov dword ptr [esp + 0Ch], 028800000h
movss xmm1, dword ptr [esp + 0Ch]
comiss xmm1, xmm0
cmova ecx, eax
mov eax, dword ptr [ebp + 8]
test ecx, ecx
lea ecx, [eax + 4]
je short loc_7ba0dc
xorps xmm0, xmm0
movss dword ptr [eax], xmm0
jmp short loc_7ba12f
loc_7ba0dc:
db 0Fh,029h,044h,024h,010h ; movaps xmmword ptr [esp + 0x10], xmm0
rsqrtss xmm1, xmm0
movss dword ptr [esp + 010h], xmm1
db 0Fh,028h,04Ch,024h,010h ; movaps xmm1, xmmword ptr [esp + 0x10]
mulss xmm0, xmm1
mulss xmm0, xmm1
mov dword ptr [esp + 0Ch], 040400000h
movss xmm4, dword ptr [esp + 0Ch]
subss xmm4, xmm0
mov dword ptr [esp + 0Ch], 03F000000h
movss xmm0, dword ptr [esp + 0Ch]
mulss xmm0, xmm1
mulss xmm0, xmm4
movaps xmm1, xmm0
mulss xmm1, xmm2
movss dword ptr [eax], xmm1
mulss xmm0, xmm3
loc_7ba12f:
movss dword ptr [ecx], xmm0
mov esp, ebp
pop ebp
ret 8
.text ends
end
