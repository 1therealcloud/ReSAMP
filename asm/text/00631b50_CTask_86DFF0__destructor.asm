.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZTV42CTaskComplexCrossRoadLookAndAchieveHeading:byte
public CTask_86DFF0__destructor
.text segment byte public use32 'CODE'
CTask_86DFF0__destructor:
mov dword ptr [ecx], offset _ZTV42CTaskComplexCrossRoadLookAndAchieveHeading
jmp near ptr _ZN12CTaskComplexD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
