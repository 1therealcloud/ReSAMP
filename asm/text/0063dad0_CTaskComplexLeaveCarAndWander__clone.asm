.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexLeaveCarAndWander__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_63dad0:near
public CTaskComplexLeaveCarAndWander__clone
public loc_63db2c
.text segment byte public use32 'CODE'
CTaskComplexLeaveCarAndWander__clone:
push -1
push offset _eh_handler_63dad0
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
je short loc_63db2c
mov edx, dword ptr [esi + 014h]
xor ecx, ecx
mov cl, byte ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTaskComplexLeaveCarAndWander__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_63db2c:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
