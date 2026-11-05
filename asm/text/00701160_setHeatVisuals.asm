.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects13m_bHeatHazeFXE:byte
public _setHeatVisuals
.text segment byte public use32 'CODE'
_setHeatVisuals:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN12CPostEffects13m_bHeatHazeFXE], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
