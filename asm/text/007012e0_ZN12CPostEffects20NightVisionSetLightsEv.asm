.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z23SetLightsForNightVisionv:near
extern _ZN12CPostEffects13m_bInCutsceneE:byte
extern _ZN12CPostEffects14m_bNightVisionE:byte
public _ZN12CPostEffects20NightVisionSetLightsEv
public loc_7012f7
.text segment byte public use32 'CODE'
_ZN12CPostEffects20NightVisionSetLightsEv:
mov al, byte ptr ds:[_ZN12CPostEffects14m_bNightVisionE]
test al, al
je short loc_7012f7
mov al, byte ptr ds:[_ZN12CPostEffects13m_bInCutsceneE]
test al, al
jne short loc_7012f7
jmp near ptr _Z23SetLightsForNightVisionv
loc_7012f7:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
