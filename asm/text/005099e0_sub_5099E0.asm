.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects30m_bSpeedFXUserFlagCurrentFrameE:byte
public _sub_5099E0
.text segment byte public use32 'CODE'
_sub_5099E0:
mov byte ptr ds:[_ZN12CPostEffects30m_bSpeedFXUserFlagCurrentFrameE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
