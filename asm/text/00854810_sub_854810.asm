.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects29m_fNightVisionSwitchOnFXCountE:byte
extern unk_8d50b0:byte
public sub_854810
.text segment byte public use32 'CODE'
sub_854810:
mov eax, dword ptr ds:[unk_8d50b0]
mov dword ptr ds:[_ZN12CPostEffects29m_fNightVisionSwitchOnFXCountE], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
