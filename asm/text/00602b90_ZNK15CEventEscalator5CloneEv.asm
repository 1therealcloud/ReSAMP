.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CEventC2Ev:near
extern _ZN6CEventnwEj:near
extern _ZTV15CEventEscalator:byte
extern _eh_handler_602b90:near
public _ZNK15CEventEscalator5CloneEv
public loc_602bd0
.text segment byte public use32 'CODE'
_ZNK15CEventEscalator5CloneEv:
push -1
push offset _eh_handler_602b90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 0Ch
call near ptr _ZN6CEventnwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 010h], eax
je short loc_602bd0
mov ecx, esi
call near ptr _ZN6CEventC2Ev
mov dword ptr [esi], offset _ZTV15CEventEscalator
mov eax, esi
loc_602bd0:
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
