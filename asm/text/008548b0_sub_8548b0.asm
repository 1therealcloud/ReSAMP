.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects18m_RadiosityPixelsYE:byte
extern unk_c17048:byte
public sub_8548b0
.text segment byte public use32 'CODE'
sub_8548b0:
mov eax, dword ptr ds:[unk_c17048]
mov dword ptr ds:[_ZN12CPostEffects18m_RadiosityPixelsYE], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
