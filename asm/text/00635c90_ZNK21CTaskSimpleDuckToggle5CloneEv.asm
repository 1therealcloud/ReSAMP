.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZTV21CTaskSimpleDuckToggle:byte
extern _eh_handler_635c90:near
public _ZNK21CTaskSimpleDuckToggle5CloneEv
public loc_635cd9
.text segment byte public use32 'CODE'
_ZNK21CTaskSimpleDuckToggle5CloneEv:
push -1
push offset _eh_handler_635c90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 0Ch
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_635cd9
mov edi, dword ptr [edi + 8]
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset _ZTV21CTaskSimpleDuckToggle
mov dword ptr [esi + 8], edi
mov eax, esi
loc_635cd9:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
