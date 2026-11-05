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
public _ZN9CPlantMgr28PreUpdateOnceForNewCameraPosERK7CVector
public loc_5dcf80
public loc_5dcf96
.text segment byte public use32 'CODE'
_ZN9CPlantMgr28PreUpdateOnceForNewCameraPosERK7CVector:
push ecx
xor eax, eax
mov ax, word ptr ds:[_ZN9CPlantMgr10m_scanCodeE]
inc ax
push esi
push edi
mov word ptr ds:[_ZN9CPlantMgr10m_scanCodeE], ax
push eax
call near ptr _ZN14CGrassRenderer18SetCurrentScanCodeEt
mov edi, dword ptr [esp + 014h]
push edi
call near ptr _ZN14CGrassRenderer18SetGlobalCameraPosERK7CVector
call near ptr _ZN9CPlantMgr18UpdateAmbientColorEv
call near ptr _ZN9CPlantMgr20CalculateWindBendingEv
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
push eax
call near ptr _ZN14CGrassRenderer20SetGlobalWindBendingEf
push 0
push edi
call near ptr _ZN9CPlantMgr22_ColEntityCache_UpdateERK7CVectorh
mov esi, dword ptr ds:[_ZN9CPlantMgr21m_CloseColEntListHeadE]
add esp, 014h
test esi, esi
je short loc_5dcf96
loc_5dcf80:
push 0FAFAFAFAh
push edi
push esi
call near ptr _ZN9CPlantMgr34_ProcessEntryCollisionDataSectionsEP17CPlantColEntEntryRK7CVectori
mov esi, dword ptr [esi + 0Ch]
add esp, 0Ch
test esi, esi
jne short loc_5dcf80
loc_5dcf96:
pop edi
mov al, 1
pop esi
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
