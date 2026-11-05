.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
public _ZN7CEntity13UpdateRwFrameEv
public loc_532b11
.text segment byte public use32 'CODE'
_ZN7CEntity13UpdateRwFrameEv:
mov eax, dword ptr [ecx + 018h]
test eax, eax
je short loc_532b11
mov eax, dword ptr [eax + 4]
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
pop ecx
loc_532b11:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
