.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CTaskComplexKillPedOnFootD2Ev:near
extern _ZTV32CTaskComplexKillPedOnFootStealth:byte
public _ZN32CTaskComplexKillPedOnFootStealthD2Ev
.text segment byte public use32 'CODE'
_ZN32CTaskComplexKillPedOnFootStealthD2Ev:
mov dword ptr [ecx], offset _ZTV32CTaskComplexKillPedOnFootStealth
jmp near ptr _ZN25CTaskComplexKillPedOnFootD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
