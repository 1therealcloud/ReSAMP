.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CDecision10SetDefaultEv:near
public _ZN9CDecisionC2Ev
.text segment byte public use32 'CODE'
_ZN9CDecisionC2Ev:
call near ptr _ZN9CDecision10SetDefaultEv
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
