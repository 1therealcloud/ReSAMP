.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup5FlushEb:near
extern _ZTV11CEventGroup:byte
public _ZN17CEventGlobalGroupD2Ev
.text segment byte public use32 'CODE'
_ZN17CEventGlobalGroupD2Ev:
push 0
mov dword ptr [ecx], offset _ZTV11CEventGroup
call near ptr _ZN11CEventGroup5FlushEb
ret
db 090h,090h
.text ends
end
