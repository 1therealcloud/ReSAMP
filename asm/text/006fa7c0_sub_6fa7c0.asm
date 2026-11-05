.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CScripted2dEffects14ms_effectPairsE:byte
extern _ZN20CScriptedEffectPairs5FlushEv:near
extern g_pedQueues:byte
extern unk_c39fe0:byte
extern unk_c3a020:byte
extern unk_c3a1a0:byte
extern unk_c3a200:byte
public sub_6fa7c0
public loc_6fa7d0
public loc_6fa7e2
public loc_6fa800
.text segment byte public use32 'CODE'
sub_6fa7c0:
or edx, 0FFFFFFFFh
push esi
mov eax, edx
xor esi, esi
jmp short loc_6fa7d0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6fa7d0:
mov cl, byte ptr [esi + unk_c3a1a0]
test cl, cl
je short loc_6fa7e2
inc esi
cmp esi, 040h
jl short loc_6fa7d0
pop esi
ret
loc_6fa7e2:
lea ecx, [esi + esi*8]
mov byte ptr [esi + unk_c3a1a0], 1
mov dword ptr [esi*4 + unk_c3a020], edx
lea ecx, [ecx*4 + unk_c3a200]
xor eax, eax
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6fa800:
mov dword ptr [ecx + eax*4], edx
mov dword ptr [ecx + eax*4 + 010h], edx
inc eax
cmp eax, 4
jl short loc_6fa800
mov byte ptr [ecx + 020h], 0
mov ecx, esi
imul ecx, ecx, 094h
add ecx, offset _ZN18CScripted2dEffects14ms_effectPairsE
call near ptr _ZN20CScriptedEffectPairs5FlushEv
mov byte ptr [esi + unk_c39fe0], 0
fld dword ptr [esp + 8]
mov eax, esi
fstp dword ptr [esi*4 + g_pedQueues]
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
