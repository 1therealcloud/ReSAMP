.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleAnimD2Ev:near
extern __vt__CTaskSimpleSlideToCoord:byte
public CTaskSimpleSlideToCoord__dtor
.text segment byte public use32 'CODE'
CTaskSimpleSlideToCoord__dtor:
mov dword ptr [ecx], offset __vt__CTaskSimpleSlideToCoord
jmp near ptr _ZN15CTaskSimpleAnimD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
