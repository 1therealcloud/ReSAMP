.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CScriptedEffectPairC2Ev:near
extern _ZN19CScriptedEffectPairD2Ev:near
extern _ZN20CScriptedEffectPairs5FlushEv:near
extern __vector_constructor:near
public _ZN20CScriptedEffectPairsC2Ev
.text segment byte public use32 'CODE'
_ZN20CScriptedEffectPairsC2Ev:
push esi
push offset _ZN19CScriptedEffectPairD2Ev
push offset _ZN19CScriptedEffectPairC2Ev
push 4
mov esi, ecx
push 024h
lea eax, [esi + 4]
push eax
call near ptr __vector_constructor
mov ecx, esi
call near ptr _ZN20CScriptedEffectPairs5FlushEv
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
