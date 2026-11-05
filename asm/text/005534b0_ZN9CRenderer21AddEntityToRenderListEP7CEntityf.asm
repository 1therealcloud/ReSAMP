.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN18CVisibilityPlugins26InsertEntityIntoSortedListEP7CEntityf:near
extern _ZN9CRenderer18ms_aVisibleLodPtrsE:byte
extern _ZN9CRenderer19ms_nNoOfVisibleLodsE:byte
extern _ZN9CRenderer21ms_aVisibleEntityPtrsE:byte
extern _ZN9CRenderer23ms_nNoOfVisibleEntitiesE:byte
public _ZN9CRenderer21AddEntityToRenderListEP7CEntityf
public loc_5534dd
public loc_553501
public loc_553521
public loc_553533
.text segment byte public use32 'CODE'
_ZN9CRenderer21AddEntityToRenderListEP7CEntityf:
push esi
mov esi, dword ptr [esp + 8]
movsx eax, word ptr [esi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
and byte ptr [eax + 012h], 0FEh
mov eax, dword ptr [esi + 01Ch]
test ah, ah
jns short loc_553501
mov ecx, dword ptr [esp + 0Ch]
push ecx
push esi
call near ptr _ZN18CVisibilityPlugins26InsertEntityIntoSortedListEP7CEntityf
add esp, 8
test al, al
jne short loc_553533
loc_5534dd:
mov al, byte ptr [esi + 034h]
test al, al
jbe short loc_553521
test dword ptr [esi + 01Ch], 0100000h
jne short loc_553521
mov eax, dword ptr ds:[_ZN9CRenderer19ms_nNoOfVisibleLodsE]
mov dword ptr [eax*4 + _ZN9CRenderer18ms_aVisibleLodPtrsE], esi
inc eax
mov dword ptr ds:[_ZN9CRenderer19ms_nNoOfVisibleLodsE], eax
pop esi
ret
loc_553501:
test ah, 040h
je short loc_5534dd
mov edx, dword ptr [esp + 0Ch]
push edx
push esi
call near ptr _ZN18CVisibilityPlugins26InsertEntityIntoSortedListEP7CEntityf
add esp, 8
test al, al
je short loc_5534dd
and dword ptr [esi + 01Ch], 0FFFF7FFFh
pop esi
ret
loc_553521:
mov eax, dword ptr ds:[_ZN9CRenderer23ms_nNoOfVisibleEntitiesE]
mov dword ptr [eax*4 + _ZN9CRenderer21ms_aVisibleEntityPtrsE], esi
inc eax
mov dword ptr ds:[_ZN9CRenderer23ms_nNoOfVisibleEntitiesE], eax
loc_553533:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
