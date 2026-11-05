.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN28CTaskComplexUseScriptedBrainC2EPKc:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6371f0:near
public CTaskComplexUseScriptedBrain__clone
public loc_63723e
.text segment byte public use32 'CODE'
CTaskComplexUseScriptedBrain__clone:
push -1
push offset _eh_handler_6371f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 01Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_63723e
add esi, 0Dh
push esi
mov ecx, eax
call near ptr _ZN28CTaskComplexUseScriptedBrainC2EPKc
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_63723e:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
