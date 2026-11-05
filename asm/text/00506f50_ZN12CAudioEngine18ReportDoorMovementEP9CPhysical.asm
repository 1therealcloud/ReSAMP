.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CAEDoorAudioEntity13AddAudioEventEiP9CPhysical:near
public _ZN12CAudioEngine18ReportDoorMovementEP9CPhysical
.text segment byte public use32 'CODE'
_ZN12CAudioEngine18ReportDoorMovementEP9CPhysical:
mov eax, dword ptr [esp + 4]
push eax
push 0A3h
add ecx, 01F50h
call near ptr _ZN18CAEDoorAudioEntity13AddAudioEventEiP9CPhysical
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
