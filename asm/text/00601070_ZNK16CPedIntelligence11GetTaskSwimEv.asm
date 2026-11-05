.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
public _ZNK16CPedIntelligence11GetTaskSwimEv
public loc_601091
.text segment byte public use32 'CODE'
_ZNK16CPedIntelligence11GetTaskSwimEv:
push esi
add ecx, 4
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov esi, eax
test esi, esi
je short loc_601091
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 0518h
jne short loc_601091
mov eax, esi
pop esi
ret
loc_601091:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
