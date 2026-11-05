.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV18CTaskSimpleJetPack:byte
extern _eh_handler_67b4e0:near
public _ZN18CTaskSimpleJetPackC2EPK7CVectorfiP7CEntity
public loc_67b57b
public loc_67b594
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleJetPackC2EPK7CVectorfiP7CEntity:
push -1
push offset _eh_handler_67b4e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
xor ebx, ebx
mov dword ptr [esi], offset _ZTV18CTaskSimpleJetPack
mov byte ptr [esi + 8], bl
mov byte ptr [esi + 9], bl
mov byte ptr [esi + 0Ah], bl
mov byte ptr [esi + 0Bh], bl
mov byte ptr [esi + 0Ch], bl
mov dword ptr [esi + 030h], ebx
mov dword ptr [esi + 034h], ebx
mov dword ptr [esi + 038h], ebx
mov dword ptr [esi + 03Ch], ebx
mov dword ptr [esi + 040h], ebx
mov dword ptr [esi + 044h], ebx
mov dword ptr [esi + 048h], ebx
mov dword ptr [esi + 04Ch], ebx
mov dword ptr [esi + 050h], ebx
mov dword ptr [esi + 058h], ecx
mov ecx, dword ptr [esp + 028h]
cmp ecx, ebx
mov dword ptr [esi + 054h], eax
lea eax, [esi + 060h]
mov dword ptr [esp + 014h], ebx
mov dword ptr [esi + 05Ch], ebx
mov dword ptr [eax], ecx
mov byte ptr [esi + 0Dh], bl
mov byte ptr [esi + 0Eh], bl
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 01Ch], ebx
mov dword ptr [esi + 020h], ebx
mov dword ptr [esi + 024h], ebx
mov dword ptr [esi + 028h], ebx
mov dword ptr [esi + 02Ch], ebx
je short loc_67b57b
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_67b57b:
mov eax, dword ptr [esp + 01Ch]
cmp eax, ebx
je short loc_67b594
mov edx, dword ptr [eax]
mov dword ptr [esi + 048h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esi + 04Ch], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esi + 050h], edx
loc_67b594:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 064h], ebx
mov dword ptr [esi + 068h], ebx
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h
.text ends
end
