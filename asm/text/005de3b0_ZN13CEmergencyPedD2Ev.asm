.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPedD2Ev:near
extern _ZTV13CEmergencyPed:byte
public _ZN13CEmergencyPedD2Ev
.text segment byte public use32 'CODE'
_ZN13CEmergencyPedD2Ev:
mov dword ptr [ecx], offset _ZTV13CEmergencyPed
jmp near ptr _ZN4CPedD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
