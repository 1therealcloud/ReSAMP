.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CCarGenerator__SwitchOff
.text segment byte public use32 'CODE'
CCarGenerator__SwitchOff:
mov word ptr [ecx + 01Ah], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
