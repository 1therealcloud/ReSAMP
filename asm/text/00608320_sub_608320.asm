.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK11CEventGroup8HasEventEPK6CEvent:near
public _sub_608320
.text segment byte public use32 'CODE'
_sub_608320:
add ecx, 068h
jmp near ptr _ZNK11CEventGroup8HasEventEPK6CEvent
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
