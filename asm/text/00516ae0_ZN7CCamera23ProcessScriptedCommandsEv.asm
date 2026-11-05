.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CCamera14ProcessFOVLerpEv:near
extern _ZN7CCamera23ProcessVectorMoveLinearEv:near
extern _ZN7CCamera24ProcessVectorTrackLinearEv:near
public _ZN7CCamera23ProcessScriptedCommandsEv
.text segment byte public use32 'CODE'
_ZN7CCamera23ProcessScriptedCommandsEv:
mov edx, ecx
call near ptr _ZN7CCamera23ProcessVectorMoveLinearEv
mov ecx, edx
call near ptr _ZN7CCamera24ProcessVectorTrackLinearEv
mov ecx, edx
jmp near ptr _ZN7CCamera14ProcessFOVLerpEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
