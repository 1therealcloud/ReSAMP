.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects14HeatHazeFXInitEv:near
extern _ZN12CPostEffects34ImmediateModeFilterStuffInitializeEv:near
public _ZN12CPostEffects36DoScreenModeDependentInitializationsEv
.text segment byte public use32 'CODE'
_ZN12CPostEffects36DoScreenModeDependentInitializationsEv:
call near ptr _ZN12CPostEffects34ImmediateModeFilterStuffInitializeEv
jmp near ptr _ZN12CPostEffects14HeatHazeFXInitEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
