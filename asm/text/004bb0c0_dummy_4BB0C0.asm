.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86FB18__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4bb0c0:near
public dummy_4BB0C0
public loc_4bb10a
public loc_4bb10c
.text segment byte public use32 'CODE'
dummy_4BB0C0:
push -1
push offset _eh_handler_4bb0c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 030h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4bb10a
mov ecx, dword ptr [esp + 018h]
xor edx, edx
mov dl, byte ptr [ecx + 010h]
mov ecx, dword ptr [ecx + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTask_86FB18__constructor
jmp short loc_4bb10c
loc_4bb10a:
xor eax, eax
loc_4bb10c:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 024h], eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
