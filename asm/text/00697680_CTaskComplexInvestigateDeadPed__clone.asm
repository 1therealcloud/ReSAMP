.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexInvestigateDeadPed__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_697680:near
public CTaskComplexInvestigateDeadPed__clone
public loc_6976ce
.text segment byte public use32 'CODE'
CTaskComplexInvestigateDeadPed__clone:
push -1
push offset _eh_handler_697680
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 03Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6976ce
mov ecx, dword ptr [esi + 0Ch]
push ecx
mov ecx, eax
call near ptr CTaskComplexInvestigateDeadPed__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_6976ce:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
