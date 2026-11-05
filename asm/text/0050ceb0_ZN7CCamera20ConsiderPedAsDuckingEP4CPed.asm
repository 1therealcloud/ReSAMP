.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
public _ZN7CCamera20ConsiderPedAsDuckingEP4CPed
public loc_50cee2
.text segment byte public use32 'CODE'
_ZN7CCamera20ConsiderPedAsDuckingEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
je short loc_50cee2
test dword ptr [esi + 046Ch], 04000000h
je short loc_50cee2
mov cl, byte ptr [eax + 019h]
test cl, cl
jne short loc_50cee2
mov eax, 1
pop esi
ret 4
loc_50cee2:
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
