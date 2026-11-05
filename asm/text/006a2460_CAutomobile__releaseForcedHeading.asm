.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CAutomobile__releaseForcedHeading
.text segment byte public use32 'CODE'
CAutomobile__releaseForcedHeading:
mov dword ptr [ecx + 0954h], 0BF800000h
ret
db 090h,090h,090h,090h,090h
.text ends
end
