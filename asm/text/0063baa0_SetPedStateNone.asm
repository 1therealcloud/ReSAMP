.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed11SetPedStateE9ePedState:near
public SetPedStateNone
.text segment byte public use32 'CODE'
SetPedStateNone:
mov ecx, dword ptr [esp + 4]
push 0
call near ptr _ZN4CPed11SetPedStateE9ePedState
ret 4
db 090h,090h
.text ends
end
