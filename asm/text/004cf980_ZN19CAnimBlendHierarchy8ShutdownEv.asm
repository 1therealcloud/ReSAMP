.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CAnimBlendHierarchy19RemoveAnimSequencesEv:near
public _ZN19CAnimBlendHierarchy8ShutdownEv
.text segment byte public use32 'CODE'
_ZN19CAnimBlendHierarchy8ShutdownEv:
push esi
mov esi, ecx
call near ptr _ZN19CAnimBlendHierarchy19RemoveAnimSequencesEv
mov byte ptr [esi + 0Ah], 0
pop esi
ret
db 090h,090h
.text ends
end
