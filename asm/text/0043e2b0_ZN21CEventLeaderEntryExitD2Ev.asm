.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CEventAreaCodesD2Ev:near
extern _ZTV21CEventLeaderEntryExit:byte
public _ZN21CEventLeaderEntryExitD2Ev
.text segment byte public use32 'CODE'
_ZN21CEventLeaderEntryExitD2Ev:
mov dword ptr [ecx], offset _ZTV21CEventLeaderEntryExit
jmp near ptr _ZN15CEventAreaCodesD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
