.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventGroup__removeActorEvent:near
public _sub_4B8620
.text segment byte public use32 'CODE'
_sub_4B8620:
add ecx, 068h
jmp near ptr CEventGroup__removeActorEvent
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
