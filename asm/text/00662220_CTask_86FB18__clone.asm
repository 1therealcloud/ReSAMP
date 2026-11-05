.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86FB18__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_662220:near
public CTask_86FB18__clone
public loc_662274
.text segment byte public use32 'CODE'
CTask_86FB18__clone:
push -1
push offset _eh_handler_662220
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
je short loc_662274
mov edx, dword ptr [esi + 0Ch]
xor ecx, ecx
mov cl, byte ptr [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr CTask_86FB18__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_662274:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
