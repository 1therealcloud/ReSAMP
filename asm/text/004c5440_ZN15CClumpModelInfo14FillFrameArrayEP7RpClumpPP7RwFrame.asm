.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _ZN15CClumpModelInfo16FillFrameArrayCBEP7RwFramePv:near
public _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 4]
push eax
push offset _ZN15CClumpModelInfo16FillFrameArrayCBEP7RwFramePv
push edx
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
