.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8FxPrim_cC2Ev:near
extern _ZTV11FxEmitter_c:byte
extern _Znwj:near
extern _eh_handler_4a2b40:near
public _ZN13FxEmitterBP_c14CreateInstanceEv
public loc_4a2b80
.text segment byte public use32 'CODE'
_ZN13FxEmitterBP_c14CreateInstanceEv:
push -1
push offset _eh_handler_4a2b40
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 014h
call near ptr _Znwj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 010h], eax
je short loc_4a2b80
mov ecx, esi
call near ptr _ZN8FxPrim_cC2Ev
mov dword ptr [esi], offset _ZTV11FxEmitter_c
mov eax, esi
loc_4a2b80:
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
