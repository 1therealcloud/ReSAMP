.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects14m_bNightVisionE:byte
extern _ZN12CPostEffects17m_bInfraredVisionE:byte
public _ZN12CPostEffects23ScriptNightVisionSwitchEb
public loc_701137
.text segment byte public use32 'CODE'
_ZN12CPostEffects23ScriptNightVisionSwitchEb:
mov cl, byte ptr [esp + 4]
xor al, al
db 03Ah,0C8h ; cmp cl, al
je short loc_701137
mov byte ptr ds:[_ZN12CPostEffects14m_bNightVisionE], 1
mov byte ptr ds:[_ZN12CPostEffects17m_bInfraredVisionE], al
ret
loc_701137:
mov byte ptr ds:[_ZN12CPostEffects14m_bNightVisionE], al
ret
db 090h,090h,090h
.text ends
end
