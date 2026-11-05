.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPhysical__GetMoveSpeed
.text segment byte public use32 'CODE'
CPhysical__GetMoveSpeed:
lea eax, [ecx + 044h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
