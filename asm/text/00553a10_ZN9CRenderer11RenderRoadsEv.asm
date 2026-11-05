.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z17SetAmbientColoursv:near
extern _Z21DeActivateDirectionalv:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN12CPostEffects16IsVisionFXActiveEv:near
extern _ZN12CPostEffects31FilterFX_RestoreDayNightBalanceEv:near
extern _ZN12CPostEffects35FilterFX_StoreAndSetDayNightBalanceEv:near
extern _ZN9CRenderer21ms_aVisibleEntityPtrsE:byte
extern _ZN9CRenderer23ms_nNoOfVisibleEntitiesE:byte
public _ZN9CRenderer11RenderRoadsEv
public loc_553a50
public loc_553a8c
public loc_553a93
public loc_553a9e
.text segment byte public use32 'CODE'
_ZN9CRenderer11RenderRoadsEv:
mov eax, dword ptr ds:[_RwEngineInstance]
push edi
push 1
push 0Eh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 014h
call dword ptr [edx + 020h]
add esp, 018h
call near ptr _Z21DeActivateDirectionalv
call near ptr _Z17SetAmbientColoursv
mov eax, dword ptr ds:[_ZN9CRenderer23ms_nNoOfVisibleEntitiesE]
xor edi, edi
test eax, eax
jle short loc_553a9e
push esi
loc_553a50:
mov esi, dword ptr [edi*4 + _ZN9CRenderer21ms_aVisibleEntityPtrsE]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jne short loc_553a93
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test byte ptr [edx + 013h], al
je short loc_553a93
call near ptr _ZN12CPostEffects16IsVisionFXActiveEv
test al, al
je short loc_553a8c
call near ptr _ZN12CPostEffects35FilterFX_StoreAndSetDayNightBalanceEv
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 048h]
call near ptr _ZN12CPostEffects31FilterFX_RestoreDayNightBalanceEv
jmp short loc_553a93
loc_553a8c:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 048h]
loc_553a93:
mov eax, dword ptr ds:[_ZN9CRenderer23ms_nNoOfVisibleEntitiesE]
inc edi
cmp edi, eax
jl short loc_553a50
pop esi
loc_553a9e:
pop edi
ret
.text ends
end
