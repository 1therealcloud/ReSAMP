.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects18m_RadiosityPixelsXE:byte
extern unk_c17044:byte
public sub_8548a0
.text segment byte public use32 'CODE'
sub_8548a0:
mov eax, dword ptr ds:[unk_c17044]
mov dword ptr ds:[_ZN12CPostEffects18m_RadiosityPixelsXE], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
