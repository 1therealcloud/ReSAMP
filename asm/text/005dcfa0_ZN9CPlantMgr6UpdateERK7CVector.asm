.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CGrassRenderer18SetCurrentScanCodeEt:near
extern _ZN14CGrassRenderer18SetGlobalCameraPosERK7CVector:near
extern _ZN14CGrassRenderer20SetGlobalWindBendingEf:near
extern _ZN9CPlantMgr10m_scanCodeE:byte
extern _ZN9CPlantMgr18UpdateAmbientColorEv:near
extern _ZN9CPlantMgr20CalculateWindBendingEv:near
extern _ZN9CPlantMgr21m_CloseColEntListHeadE:byte
extern _ZN9CPlantMgr22_ColEntityCache_UpdateERK7CVectorh:near
extern _ZN9CPlantMgr34_ProcessEntryCollisionDataSectionsEP17CPlantColEntEntryRK7CVectori:near
extern unk_c09170:byte
extern unk_c09171:byte
public _ZN9CPlantMgr6UpdateERK7CVector
public loc_5dcff3
public loc_5dcff5
public loc_5dd020
public loc_5dd032
.text segment byte public use32 'CODE'
_ZN9CPlantMgr6UpdateERK7CVector:
push ecx
xor eax, eax
mov ax, word ptr ds:[_ZN9CPlantMgr10m_scanCodeE]
inc ax
push ebx
push esi
push edi
mov word ptr ds:[_ZN9CPlantMgr10m_scanCodeE], ax
push eax
call near ptr _ZN14CGrassRenderer18SetCurrentScanCodeEt
mov edi, dword ptr [esp + 018h]
push edi
call near ptr _ZN14CGrassRenderer18SetGlobalCameraPosERK7CVector
call near ptr _ZN9CPlantMgr18UpdateAmbientColorEv
call near ptr _ZN9CPlantMgr20CalculateWindBendingEv
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
push eax
call near ptr _ZN14CGrassRenderer20SetGlobalWindBendingEf
mov al, byte ptr ds:[unk_c09171]
add esp, 0Ch
inc al
test al, 01Fh
mov byte ptr ds:[unk_c09171], al
jne short loc_5dcff3
push 0
jmp short loc_5dcff5
loc_5dcff3:
push 1
loc_5dcff5:
push edi
call near ptr _ZN9CPlantMgr22_ColEntityCache_UpdateERK7CVectorh
mov al, byte ptr ds:[unk_c09170]
mov esi, dword ptr ds:[_ZN9CPlantMgr21m_CloseColEntListHeadE]
xor ecx, ecx
mov cl, al
add esp, 8
and ecx, 7
inc al
test esi, esi
mov ebx, ecx
mov byte ptr ds:[unk_c09170], al
je short loc_5dd032
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5dd020:
push ebx
push edi
push esi
call near ptr _ZN9CPlantMgr34_ProcessEntryCollisionDataSectionsEP17CPlantColEntEntryRK7CVectori
mov esi, dword ptr [esi + 0Ch]
add esp, 0Ch
test esi, esi
jne short loc_5dd020
loc_5dd032:
pop edi
pop esi
mov al, 1
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
