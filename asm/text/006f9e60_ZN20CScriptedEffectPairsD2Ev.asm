.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CScriptedEffectPairD2Ev:near
extern __vector_destructor:near
public _ZN20CScriptedEffectPairsD2Ev
.text segment byte public use32 'CODE'
_ZN20CScriptedEffectPairsD2Ev:
push offset _ZN19CScriptedEffectPairD2Ev
push 4
push 024h
add ecx, 4
push ecx
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
