.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPhysical__GetTurnSpeed
.text segment byte public use32 'CODE'
CPhysical__GetTurnSpeed:
lea eax, [ecx + 050h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
