.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskSimpleJetPackC2EPK7CVectorfiP7CEntity:near
extern _ZN5CTasknwEj:near
extern _eh_handler_67c690:near
public _ZNK18CTaskSimpleJetPack5CloneEv
public loc_67c6ea
.text segment byte public use32 'CODE'
_ZNK18CTaskSimpleJetPack5CloneEv:
push -1
push offset _eh_handler_67c690
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 070h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_67c6ea
mov ecx, dword ptr [esi + 060h]
mov edx, dword ptr [esi + 058h]
push ecx
mov ecx, dword ptr [esi + 054h]
push edx
push ecx
add esi, 048h
push esi
mov ecx, eax
call near ptr _ZN18CTaskSimpleJetPackC2EPK7CVectorfiP7CEntity
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_67c6ea:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
