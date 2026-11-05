.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86E720__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_63d780:near
public CTask_86E720__clone
public loc_63d7c4
public loc_63d7c6
.text segment byte public use32 'CODE'
CTask_86E720__clone:
push -1
push offset _eh_handler_63d780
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
je short loc_63d7c4
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTask_86E720__constructor
jmp short loc_63d7c6
loc_63d7c4:
xor eax, eax
loc_63d7c6:
mov ecx, dword ptr [esi + 014h]
mov dword ptr [eax + 014h], ecx
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
