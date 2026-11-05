.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects13m_bInCutsceneE:byte
extern _ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE:byte
extern unk_c3f860:byte
public _ZN12CPostEffects31FilterFX_RestoreDayNightBalanceEv
public loc_7034e3
.text segment byte public use32 'CODE'
_ZN12CPostEffects31FilterFX_RestoreDayNightBalanceEv:
mov al, byte ptr ds:[_ZN12CPostEffects13m_bInCutsceneE]
test al, al
jne short loc_7034e3
mov eax, dword ptr ds:[unk_c3f860]
mov dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE], eax
loc_7034e3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
