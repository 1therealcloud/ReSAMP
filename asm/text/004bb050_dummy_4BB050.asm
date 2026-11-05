.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_HandGesture__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4bb050:near
public dummy_4BB050
public loc_4bb09e
public loc_4bb0a0
.text segment byte public use32 'CODE'
dummy_4BB050:
push -1
push offset _eh_handler_4bb050
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 018h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4bb09e
mov edx, dword ptr [esp + 018h]
xor ecx, ecx
mov cl, byte ptr [edx + 014h]
push ecx
mov ecx, dword ptr [edx + 010h]
mov edx, dword ptr [edx + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTask_HandGesture__constructor
jmp short loc_4bb0a0
loc_4bb09e:
xor eax, eax
loc_4bb0a0:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 024h], eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
