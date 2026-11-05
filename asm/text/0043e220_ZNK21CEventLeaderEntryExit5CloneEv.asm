.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CEventAreaCodesC2EP4CPed:near
extern _ZN6CEventnwEj:near
extern _ZTV21CEventLeaderEntryExit:byte
extern _eh_handler_43e220:near
public _ZNK21CEventLeaderEntryExit5CloneEv
public loc_43e267
.text segment byte public use32 'CODE'
_ZNK21CEventLeaderEntryExit5CloneEv:
push -1
push offset _eh_handler_43e220
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 010h
mov edi, ecx
call near ptr _ZN6CEventnwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_43e267
mov eax, dword ptr [edi + 0Ch]
push eax
mov ecx, esi
call near ptr _ZN15CEventAreaCodesC2EP4CPed
mov dword ptr [esi], offset _ZTV21CEventLeaderEntryExit
mov eax, esi
loc_43e267:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
