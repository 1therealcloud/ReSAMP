.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_870010__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_66d3d0:near
public CTask_870010__clone
public loc_66d422
.text segment byte public use32 'CODE'
CTask_870010__clone:
push -1
push offset _eh_handler_66d3d0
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
je short loc_66d422
mov ecx, dword ptr [esi + 018h]
push ecx
add esi, 0Ch
push esi
mov ecx, eax
call near ptr CTask_870010__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_66d422:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
