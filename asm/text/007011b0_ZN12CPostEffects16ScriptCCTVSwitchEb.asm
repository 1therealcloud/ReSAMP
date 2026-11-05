.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects7m_bCCTVE:byte
public _ZN12CPostEffects16ScriptCCTVSwitchEb
.text segment byte public use32 'CODE'
_ZN12CPostEffects16ScriptCCTVSwitchEb:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN12CPostEffects7m_bCCTVE], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
