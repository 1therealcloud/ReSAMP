.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86D7FC:byte
extern _eh_handler_623190:near
public CTask_86D7FC__clone
public loc_6231ff
.text segment byte public use32 'CODE'
CTask_86D7FC__clone:
push -1
push offset _eh_handler_623190
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 018h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_6231ff
push ebp
mov ebp, dword ptr [edi + 010h]
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi + 010h], ebp
pop ebp
mov dword ptr [esi + 0Ch], edi
pop edi
mov dword ptr [esi], offset __vt__CTask_86D7FC
mov byte ptr [esi + 8], 0
mov dword ptr [esi + 014h], 0
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_6231ff:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
