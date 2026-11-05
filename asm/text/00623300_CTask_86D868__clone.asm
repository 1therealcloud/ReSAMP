.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTask_86D868__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_623300:near
public _CTask_86D868__clone
public loc_62335e
.text segment byte public use32 'CODE'
_CTask_86D868__clone:
push -1
push offset _eh_handler_623300
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 024h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_62335e
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [esi + 01Ch]
push ecx
mov ecx, dword ptr [esi + 018h]
push edx
mov edx, dword ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
push ecx
mov ecx, eax
call near ptr _CTask_86D868__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_62335e:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
