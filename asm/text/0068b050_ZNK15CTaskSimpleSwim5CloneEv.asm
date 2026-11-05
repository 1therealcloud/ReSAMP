.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleSwimC2EPK7CVectorP4CPed:near
extern _ZN5CTasknwEj:near
extern _eh_handler_68b050:near
public _ZNK15CTaskSimpleSwim5CloneEv
public loc_68b0a2
.text segment byte public use32 'CODE'
_ZNK15CTaskSimpleSwim5CloneEv:
push -1
push offset _eh_handler_68b050
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 064h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_68b0a2
mov ecx, dword ptr [esi + 020h]
push ecx
add esi, 014h
push esi
mov ecx, eax
call near ptr _ZN15CTaskSimpleSwimC2EPK7CVectorP4CPed
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_68b0a2:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
