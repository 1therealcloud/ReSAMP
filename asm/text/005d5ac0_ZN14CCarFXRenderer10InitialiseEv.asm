.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline10CreatePipeEv:near
public _ZN14CCarFXRenderer10InitialiseEv
.text segment byte public use32 'CODE'
_ZN14CCarFXRenderer10InitialiseEv:
call near ptr _ZN24CCustomCarEnvMapPipeline10CreatePipeEv
neg eax
sbb eax, eax
neg eax
ret
db 090h,090h,090h,090h
.text ends
end
