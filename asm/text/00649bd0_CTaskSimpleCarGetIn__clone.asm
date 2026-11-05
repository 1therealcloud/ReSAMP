.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCarGetIn__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_649bd0:near
public CTaskSimpleCarGetIn__clone
public loc_649c26
.text segment byte public use32 'CODE'
CTaskSimpleCarGetIn__clone:
push -1
push offset _eh_handler_649bd0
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
je short loc_649c26
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [esi + 01Ch]
push ecx
mov ecx, dword ptr [esi + 018h]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleCarGetIn__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_649c26:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
