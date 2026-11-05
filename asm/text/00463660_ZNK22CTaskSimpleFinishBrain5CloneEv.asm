.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZTV22CTaskSimpleFinishBrain:byte
extern _eh_handler_463660:near
public _ZNK22CTaskSimpleFinishBrain5CloneEv
public loc_4636a0
.text segment byte public use32 'CODE'
_ZNK22CTaskSimpleFinishBrain5CloneEv:
push -1
push offset _eh_handler_463660
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 8
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 010h], eax
je short loc_4636a0
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset _ZTV22CTaskSimpleFinishBrain
mov eax, esi
loc_4636a0:
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
