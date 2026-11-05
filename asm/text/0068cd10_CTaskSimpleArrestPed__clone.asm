.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleArrestPed__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_68cd10:near
public CTaskSimpleArrestPed__clone
public loc_68cd5e
.text segment byte public use32 'CODE'
CTaskSimpleArrestPed__clone:
push -1
push offset _eh_handler_68cd10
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
je short loc_68cd5e
mov ecx, dword ptr [esi + 8]
push ecx
mov ecx, eax
call near ptr CTaskSimpleArrestPed__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_68cd5e:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
