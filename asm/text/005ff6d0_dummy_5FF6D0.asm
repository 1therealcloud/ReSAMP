.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CEventEditableResponseC2Ev:near
extern _ZN6CEventnwEj:near
extern _eh_handler_5ff6d0:near
extern _vmt_CEvent_86CC78:byte
public dummy_5FF6D0
public loc_5ff710
.text segment byte public use32 'CODE'
dummy_5FF6D0:
push -1
push offset _eh_handler_5ff6d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 014h
call near ptr _ZN6CEventnwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 010h], eax
je short loc_5ff710
mov ecx, esi
call near ptr _ZN22CEventEditableResponseC2Ev
mov dword ptr [esi], offset _vmt_CEvent_86CC78
mov eax, esi
loc_5ff710:
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
