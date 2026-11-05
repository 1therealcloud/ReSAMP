.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CScripted2dEffects14ms_effectPairsE:byte
extern _ZN20CScriptedEffectPairsD2Ev:near
extern __vector_destructor:near
public sub_856ab0
.text segment byte public use32 'CODE'
sub_856ab0:
push offset _ZN20CScriptedEffectPairsD2Ev
push 040h
push 094h
push offset _ZN18CScripted2dEffects14ms_effectPairsE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
