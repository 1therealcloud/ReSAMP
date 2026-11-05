.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb:near
extern _ZN5CTasknwEj:near
extern _ZTV15CTaskSimpleChat:byte
extern _eh_handler_5f65e0:near
extern aChat:byte
public _ZNK15CTaskSimpleChat5CloneEv
public loc_5f663f
.text segment byte public use32 'CODE'
_ZNK15CTaskSimpleChat5CloneEv:
push -1
push offset _eh_handler_5f65e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 034h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_5f663f
mov ecx, dword ptr [edi + 020h]
push eax
push offset aChat
push 01A0h
push ecx
push 0C0800000h
push 040800000h
push 0Ch
push eax
mov ecx, esi
call near ptr _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb
mov dword ptr [esi], offset _ZTV15CTaskSimpleChat
mov eax, esi
loc_5f663f:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
