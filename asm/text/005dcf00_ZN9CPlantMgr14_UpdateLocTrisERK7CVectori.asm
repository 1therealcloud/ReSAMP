.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPlantMgr21m_CloseColEntListHeadE:byte
extern _ZN9CPlantMgr34_ProcessEntryCollisionDataSectionsEP17CPlantColEntEntryRK7CVectori:near
public _ZN9CPlantMgr14_UpdateLocTrisERK7CVectori
public loc_5dcf15
public loc_5dcf29
.text segment byte public use32 'CODE'
_ZN9CPlantMgr14_UpdateLocTrisERK7CVectori:
push esi
mov esi, dword ptr ds:[_ZN9CPlantMgr21m_CloseColEntListHeadE]
test esi, esi
je short loc_5dcf29
push ebx
mov ebx, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 014h]
loc_5dcf15:
push edi
push ebx
push esi
call near ptr _ZN9CPlantMgr34_ProcessEntryCollisionDataSectionsEP17CPlantColEntEntryRK7CVectori
mov esi, dword ptr [esi + 0Ch]
add esp, 0Ch
test esi, esi
jne short loc_5dcf15
pop edi
pop ebx
loc_5dcf29:
mov al, 1
pop esi
ret
db 090h,090h,090h
.text ends
end
