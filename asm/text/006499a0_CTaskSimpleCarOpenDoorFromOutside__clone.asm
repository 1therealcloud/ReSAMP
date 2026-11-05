.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCarOpenDoorFromOutside__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6499a0:near
public CTaskSimpleCarOpenDoorFromOutside__clone
public loc_6499fc
.text segment byte public use32 'CODE'
CTaskSimpleCarOpenDoorFromOutside__clone:
push -1
push offset _eh_handler_6499a0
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
je short loc_6499fc
mov edx, dword ptr [esi + 01Ch]
xor ecx, ecx
mov cl, byte ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleCarOpenDoorFromOutside__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_6499fc:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
