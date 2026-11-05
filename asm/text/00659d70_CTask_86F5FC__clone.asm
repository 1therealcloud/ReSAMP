.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86F5FC:byte
extern _eh_handler_659d70:near
public CTask_86F5FC__clone
public loc_659dc9
.text segment byte public use32 'CODE'
CTask_86F5FC__clone:
push -1
push offset _eh_handler_659d70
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
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_659dc9
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset __vt__CTask_86F5FC
add edi, 0Ch
mov ecx, dword ptr [edi]
lea eax, [esi + 0Ch]
mov dword ptr [eax], ecx
mov edx, dword ptr [edi + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [edi + 8]
mov dword ptr [eax + 8], ecx
mov eax, esi
loc_659dc9:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
