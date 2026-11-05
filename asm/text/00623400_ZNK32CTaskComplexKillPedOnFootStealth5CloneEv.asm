.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN32CTaskComplexKillPedOnFootStealthC2EP4CPed:near
extern _ZN5CTasknwEj:near
extern _eh_handler_623400:near
public _ZNK32CTaskComplexKillPedOnFootStealth5CloneEv
public loc_62344e
.text segment byte public use32 'CODE'
_ZNK32CTaskComplexKillPedOnFootStealth5CloneEv:
push -1
push offset _eh_handler_623400
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 048h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_62344e
mov ecx, dword ptr [esi + 010h]
push ecx
mov ecx, eax
call near ptr _ZN32CTaskComplexKillPedOnFootStealthC2EP4CPed
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_62344e:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
