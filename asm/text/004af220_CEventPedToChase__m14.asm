.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed7IsAliveEv:near
public CEventPedToChase__m14
.text segment byte public use32 'CODE'
CEventPedToChase__m14:
mov ecx, dword ptr [esp + 4]
call near ptr _ZNK4CPed7IsAliveEv
test al, al
setne al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
