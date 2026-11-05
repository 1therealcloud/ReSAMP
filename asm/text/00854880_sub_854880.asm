.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects23m_HeatHazeFXRenderSizeYE:byte
extern __ftol2:near
extern unk_859524:byte
extern unk_85f114:byte
extern unk_c17048:byte
public sub_854880
.text segment byte public use32 'CODE'
sub_854880:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_85f114]
call near ptr __ftol2
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRenderSizeYE], eax
ret
db 090h,090h,090h
.text ends
end
