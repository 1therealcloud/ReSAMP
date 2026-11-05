.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects23m_HeatHazeFXRenderSizeXE:byte
extern __ftol2:near
extern unk_859520:byte
extern unk_85f114:byte
extern unk_c17044:byte
public sub_854860
.text segment byte public use32 'CODE'
sub_854860:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85f114]
call near ptr __ftol2
mov dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRenderSizeXE], eax
ret
db 090h,090h,090h
.text ends
end
