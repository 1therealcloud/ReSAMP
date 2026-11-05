.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86F334__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_655b90:near
public CTask_86F334__clone
public loc_655bf7
.text segment byte public use32 'CODE'
CTask_86F334__clone:
push -1
push offset _eh_handler_655b90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 04Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_655bf7
xor ecx, ecx
mov cl, byte ptr [esi + 049h]
lea edx, [esi + 02Ch]
and ecx, 0FFFFFF01h
push ecx
push edx
lea ecx, [esi + 020h]
push ecx
movsx ecx, byte ptr [esi + 048h]
lea edx, [esi + 014h]
push edx
push ecx
mov ecx, eax
call near ptr CTask_86F334__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_655bf7:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
