.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects29m_fWaterFXStartUnderWaternessE:byte
public _sub_6E5410
.text segment byte public use32 'CODE'
_sub_6E5410:
fld dword ptr ds:[_ZN12CPostEffects29m_fWaterFXStartUnderWaternessE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
