.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17CAnimatedBuilding16ProcessCollisionEv
.text segment byte public use32 'CODE'
_ZN17CAnimatedBuilding16ProcessCollisionEv:
or dword ptr [ecx + 01Ch], 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
