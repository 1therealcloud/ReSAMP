.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects13m_bInCutsceneE:byte
extern _ZN12CPostEffects14m_bNightVisionE:byte
extern _ZN12CPostEffects17m_bInfraredVisionE:byte
public _ZN12CPostEffects16IsVisionFXActiveEv
public loc_70350b
public loc_70350e
.text segment byte public use32 'CODE'
_ZN12CPostEffects16IsVisionFXActiveEv:
mov al, byte ptr ds:[_ZN12CPostEffects13m_bInCutsceneE]
test al, al
jne short loc_70350b
mov al, byte ptr ds:[_ZN12CPostEffects14m_bNightVisionE]
test al, al
jne short loc_70350e
mov al, byte ptr ds:[_ZN12CPostEffects17m_bInfraredVisionE]
test al, al
jne short loc_70350e
loc_70350b:
xor al, al
ret
loc_70350e:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
