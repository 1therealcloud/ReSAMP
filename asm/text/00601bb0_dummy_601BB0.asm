.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CEventHandler12HandleEventsEv:near
public dummy_601BB0
.text segment byte public use32 'CODE'
dummy_601BB0:
add ecx, 034h
jmp near ptr _ZN13CEventHandler12HandleEventsEv
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
