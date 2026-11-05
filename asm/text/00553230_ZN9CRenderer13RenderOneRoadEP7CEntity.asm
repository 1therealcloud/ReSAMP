.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects16IsVisionFXActiveEv:near
extern _ZN12CPostEffects31FilterFX_RestoreDayNightBalanceEv:near
extern _ZN12CPostEffects35FilterFX_StoreAndSetDayNightBalanceEv:near
public _ZN9CRenderer13RenderOneRoadEP7CEntity
public loc_55324c
.text segment byte public use32 'CODE'
_ZN9CRenderer13RenderOneRoadEP7CEntity:
call near ptr _ZN12CPostEffects16IsVisionFXActiveEv
test al, al
je short loc_55324c
call near ptr _ZN12CPostEffects35FilterFX_StoreAndSetDayNightBalanceEv
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx]
call dword ptr [eax + 048h]
jmp near ptr _ZN12CPostEffects31FilterFX_RestoreDayNightBalanceEv
loc_55324c:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx]
jmp dword ptr [edx + 048h]
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
