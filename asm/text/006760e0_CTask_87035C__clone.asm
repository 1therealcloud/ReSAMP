.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_87035C__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6760e0:near
public CTask_87035C__clone
public loc_676138
.text segment byte public use32 'CODE'
CTask_87035C__clone:
push -1
push offset _eh_handler_6760e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 038h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_676138
mov edx, dword ptr [esi + 0Ch]
xor ecx, ecx
mov cl, byte ptr [esi + 010h]
push ecx
mov ecx, dword ptr [esi + 8]
push edx
push ecx
mov ecx, eax
call near ptr CTask_87035C__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_676138:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
