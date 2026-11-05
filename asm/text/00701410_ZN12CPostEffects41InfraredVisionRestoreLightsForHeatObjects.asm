.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z41RestoreLightsForInfraredVisionHeatObjectsv:near
extern _ZN12CPostEffects13m_bInCutsceneE:byte
extern _ZN12CPostEffects17m_bInfraredVisionE:byte
public _ZN12CPostEffects41InfraredVisionRestoreLightsForHeatObjectsEv
public loc_701427
.text segment byte public use32 'CODE'
_ZN12CPostEffects41InfraredVisionRestoreLightsForHeatObjectsEv:
mov al, byte ptr ds:[_ZN12CPostEffects17m_bInfraredVisionE]
test al, al
je short loc_701427
mov al, byte ptr ds:[_ZN12CPostEffects13m_bInCutsceneE]
test al, al
jne short loc_701427
jmp near ptr _Z41RestoreLightsForInfraredVisionHeatObjectsv
loc_701427:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
