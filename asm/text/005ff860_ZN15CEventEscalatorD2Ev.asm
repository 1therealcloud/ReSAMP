.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CEventD2Ev:near
public _ZN15CEventEscalatorD2Ev
.text segment byte public use32 'CODE'
_ZN15CEventEscalatorD2Ev:
jmp near ptr _ZN6CEventD2Ev
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
