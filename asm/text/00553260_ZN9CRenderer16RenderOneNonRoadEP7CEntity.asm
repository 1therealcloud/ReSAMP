.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN12CPostEffects14m_bNightVisionE:byte
extern _ZN12CPostEffects16IsVisionFXActiveEv:near
extern _ZN12CPostEffects17m_bInfraredVisionE:byte
extern _ZN12CPostEffects20NightVisionSetLightsEv:near
extern _ZN12CPostEffects31FilterFX_RestoreDayNightBalanceEv:near
extern _ZN12CPostEffects35FilterFX_StoreAndSetDayNightBalanceEv:near
extern _ZN12CPostEffects40InfraredVisionSetLightsForDefaultObjectsEv:near
extern _ZN18CVisibilityPlugins18RenderAlphaAtomicsEv:near
extern _ZN18CVisibilityPlugins19InitAlphaAtomicListEv:near
extern _ZN18CVisibilityPlugins21SetupVehicleVariablesEP7RpClump:near
extern _ZN8CVehicle11SetupRenderEv:near
extern _ZN8CVehicle16ResetAfterRenderEv:near
extern _ZN8CVehicle25RenderDriverAndPassengersEv:near
public _ZN9CRenderer16RenderOneNonRoadEP7CEntity
public loc_55327b
public loc_5532b0
public loc_5532c9
public loc_5532e0
public loc_5532ee
public loc_553301
public loc_553308
public loc_55333d
public loc_553356
public loc_553362
.text segment byte public use32 'CODE'
_ZN9CRenderer16RenderOneNonRoadEP7CEntity:
push esi
mov esi, dword ptr [esp + 8]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 3
jne short loc_55327b
cmp dword ptr [esi + 0530h], 032h
je near ptr loc_553362
loc_55327b:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 04Ch]
mov byte ptr [esp + 8], al
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
jne short loc_5532b0
mov ecx, dword ptr [esi + 018h]
push ecx
call near ptr _ZN18CVisibilityPlugins21SetupVehicleVariablesEP7RpClump
add esp, 4
call near ptr _ZN18CVisibilityPlugins19InitAlphaAtomicListEv
mov ecx, esi
call near ptr _ZN8CVehicle25RenderDriverAndPassengersEv
mov ecx, esi
call near ptr _ZN8CVehicle11SetupRenderEv
jmp short loc_5532c9
loc_5532b0:
test dword ptr [esi + 01Ch], 08000000h
jne short loc_5532c9
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 014h
call dword ptr [edx + 020h]
add esp, 8
loc_5532c9:
call near ptr _ZN12CPostEffects16IsVisionFXActiveEv
test al, al
je short loc_553301
mov al, byte ptr ds:[_ZN12CPostEffects14m_bNightVisionE]
test al, al
je short loc_5532e0
call near ptr _ZN12CPostEffects20NightVisionSetLightsEv
loc_5532e0:
mov al, byte ptr ds:[_ZN12CPostEffects17m_bInfraredVisionE]
test al, al
je short loc_5532ee
call near ptr _ZN12CPostEffects40InfraredVisionSetLightsForDefaultObjectsEv
loc_5532ee:
call near ptr _ZN12CPostEffects35FilterFX_StoreAndSetDayNightBalanceEv
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 048h]
call near ptr _ZN12CPostEffects31FilterFX_RestoreDayNightBalanceEv
jmp short loc_553308
loc_553301:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 048h]
loc_553308:
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
jne short loc_55333d
or dword ptr [esi + 01Ch], 02000h
call near ptr _ZN18CVisibilityPlugins18RenderAlphaAtomicsEv
mov eax, dword ptr [esi + 01Ch]
and eax, 0FFFFDFFFh
mov ecx, esi
mov dword ptr [esi + 01Ch], eax
call near ptr _ZN8CVehicle16ResetAfterRenderEv
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 050h]
pop esi
ret
loc_55333d:
test dword ptr [esi + 01Ch], 08000000h
jne short loc_553356
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 014h
call dword ptr [ecx + 020h]
add esp, 8
loc_553356:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 050h]
loc_553362:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
