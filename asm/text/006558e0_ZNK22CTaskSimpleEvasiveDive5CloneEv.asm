.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleEvasiveDive__CTaskSimpleEvasiveDive:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6558e0:near
public _ZNK22CTaskSimpleEvasiveDive5CloneEv
public loc_65592e
.text segment byte public use32 'CODE'
_ZNK22CTaskSimpleEvasiveDive5CloneEv:
push -1
push offset _eh_handler_6558e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 014h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_65592e
mov ecx, dword ptr [esi + 8]
push ecx
mov ecx, eax
call near ptr CTaskSimpleEvasiveDive__CTaskSimpleEvasiveDive
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_65592e:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
