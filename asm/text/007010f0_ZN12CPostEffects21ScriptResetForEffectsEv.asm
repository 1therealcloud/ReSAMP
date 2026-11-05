.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel17m_bWaterFogScriptE:byte
extern _ZN12CPostEffects13m_bHeatHazeFXE:byte
extern _ZN12CPostEffects14m_bNightVisionE:byte
extern _ZN12CPostEffects17m_bDarknessFilterE:byte
extern _ZN12CPostEffects17m_bInfraredVisionE:byte
extern _ZN12CPostEffects7m_bCCTVE:byte
public _ZN12CPostEffects21ScriptResetForEffectsEv
.text segment byte public use32 'CODE'
_ZN12CPostEffects21ScriptResetForEffectsEv:
xor al, al
mov byte ptr ds:[_ZN12CPostEffects14m_bNightVisionE], al
mov byte ptr ds:[_ZN12CPostEffects17m_bInfraredVisionE], al
mov byte ptr ds:[_ZN12CPostEffects13m_bHeatHazeFXE], al
mov byte ptr ds:[_ZN12CPostEffects17m_bDarknessFilterE], al
mov byte ptr ds:[_ZN12CPostEffects7m_bCCTVE], al
mov byte ptr ds:[_ZN11CWaterLevel17m_bWaterFogScriptE], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
