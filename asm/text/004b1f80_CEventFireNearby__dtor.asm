.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV6CEvent:byte
public CEventFireNearby__dtor
.text segment byte public use32 'CODE'
CEventFireNearby__dtor:
mov dword ptr [ecx], offset _ZTV6CEvent
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
