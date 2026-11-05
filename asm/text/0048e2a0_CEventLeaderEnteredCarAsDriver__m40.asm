.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventLeaderEnteredCarAsDriver__ctor:near
extern _ZN6CEventnwEj:near
extern _eh_handler_48e2a0:near
public CEventLeaderEnteredCarAsDriver__m40
public loc_48e2ee
.text segment byte public use32 'CODE'
CEventLeaderEnteredCarAsDriver__m40:
push -1
push offset _eh_handler_48e2a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 018h
mov esi, ecx
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_48e2ee
mov ecx, dword ptr [esi + 014h]
push ecx
mov ecx, eax
call near ptr CEventLeaderEnteredCarAsDriver__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_48e2ee:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
