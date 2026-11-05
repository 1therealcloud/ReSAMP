.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects13m_bInCutsceneE:byte
extern _ZN12CPostEffects25m_VisionFXDayNightBalanceE:byte
extern _ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE:byte
extern unk_c3f860:byte
public _ZN12CPostEffects35FilterFX_StoreAndSetDayNightBalanceEv
public loc_7034cf
.text segment byte public use32 'CODE'
_ZN12CPostEffects35FilterFX_StoreAndSetDayNightBalanceEv:
mov al, byte ptr ds:[_ZN12CPostEffects13m_bInCutsceneE]
test al, al
jne short loc_7034cf
mov eax, dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
mov ecx, dword ptr ds:[_ZN12CPostEffects25m_VisionFXDayNightBalanceE]
mov dword ptr ds:[unk_c3f860], eax
mov dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE], ecx
loc_7034cf:
ret
.text ends
end
