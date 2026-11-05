.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV6CEvent:byte
public _CEvent_85B030__destructor
.text segment byte public use32 'CODE'
_CEvent_85B030__destructor:
mov dword ptr [ecx], offset _ZTV6CEvent
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
