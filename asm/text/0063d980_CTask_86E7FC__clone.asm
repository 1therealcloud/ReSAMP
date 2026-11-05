.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86E7FC__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_63d980:near
public CTask_86E7FC__clone
public loc_63d9ce
.text segment byte public use32 'CODE'
CTask_86E7FC__clone:
push -1
push offset _eh_handler_63d980
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 020h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_63d9ce
mov ecx, dword ptr [esi + 0Ch]
push ecx
mov ecx, eax
call near ptr CTask_86E7FC__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_63d9ce:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
