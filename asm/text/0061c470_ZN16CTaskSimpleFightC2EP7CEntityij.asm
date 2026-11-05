.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV16CTaskSimpleFight:byte
extern _eh_handler_61c470:near
public _ZN16CTaskSimpleFightC2EP7CEntityij
public loc_61c4e8
public loc_61c4f8
.text segment byte public use32 'CODE'
_ZN16CTaskSimpleFightC2EP7CEntityij:
push -1
push offset _eh_handler_61c470
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov edi, dword ptr [esp + 01Ch]
xor eax, eax
or cl, 0FFh
cmp edi, eax
mov byte ptr [esi + 024h], cl
mov byte ptr [esi + 025h], cl
mov cl, byte ptr [esp + 020h]
lea edx, [esi + 018h]
mov dword ptr [esp + 014h], eax
mov dword ptr [esi], offset _ZTV16CTaskSimpleFight
mov byte ptr [esi + 8], al
mov byte ptr [esi + 9], 1
mov byte ptr [esi + 0Ah], al
mov dword ptr [esi + 0Ch], 021h
mov word ptr [esi + 012h], ax
mov byte ptr [esi + 014h], al
mov byte ptr [esi + 015h], al
mov dword ptr [edx], edi
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov byte ptr [esi + 026h], cl
mov byte ptr [esi + 027h], al
je short loc_61c4e8
push edx
mov ecx, edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_61c4e8:
mov eax, dword ptr [esp + 024h]
cmp eax, 0EA60h
jbe short loc_61c4f8
mov eax, 0EA60h
loc_61c4f8:
mov ecx, dword ptr [esp + 0Ch]
mov word ptr [esi + 010h], ax
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
