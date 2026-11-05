.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CTaskSimpleFightC2EP7CEntityij:near
extern _ZN5CTasknwEj:near
extern _eh_handler_622e40:near
public _ZNK16CTaskSimpleFight5CloneEv
public loc_622e98
.text segment byte public use32 'CODE'
_ZNK16CTaskSimpleFight5CloneEv:
push -1
push offset _eh_handler_622e40
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 028h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_622e98
movzx ecx, word ptr [esi + 010h]
movsx edx, byte ptr [esi + 027h]
push ecx
mov ecx, dword ptr [esi + 018h]
push edx
push ecx
mov ecx, eax
call near ptr _ZN16CTaskSimpleFightC2EP7CEntityij
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_622e98:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
