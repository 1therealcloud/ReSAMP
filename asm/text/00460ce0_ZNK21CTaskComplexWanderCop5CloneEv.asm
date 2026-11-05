.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexWanderC2Eih:near
extern _ZN5CTasknwEj:near
extern _eh_handler_460ce0:near
public _ZNK21CTaskComplexWanderCop5CloneEv
public loc_460d34
.text segment byte public use32 'CODE'
_ZNK21CTaskComplexWanderCop5CloneEv:
push -1
push offset _eh_handler_460ce0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 050h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_460d34
mov edx, dword ptr [esi + 0Ch]
xor ecx, ecx
mov cl, byte ptr [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr _ZN18CTaskComplexWanderC2Eih
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_460d34:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
