.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleSetPedAsAutoDriver__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_64a2f0:near
public CTaskSimpleSetPedAsAutoDriver__clone
public loc_64a33e
.text segment byte public use32 'CODE'
CTaskSimpleSetPedAsAutoDriver__clone:
push -1
push offset _eh_handler_64a2f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 0Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_64a33e
mov ecx, dword ptr [esi + 8]
push ecx
mov ecx, eax
call near ptr CTaskSimpleSetPedAsAutoDriver__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_64a33e:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
