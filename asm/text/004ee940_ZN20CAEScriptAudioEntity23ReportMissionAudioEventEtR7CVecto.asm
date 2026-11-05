.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEScriptAudioEntity24ProcessMissionAudioEventEtR7CVectorP9CPhysicalff:near
public _ZN20CAEScriptAudioEntity23ReportMissionAudioEventEtR7CVector
.text segment byte public use32 'CODE'
_ZN20CAEScriptAudioEntity23ReportMissionAudioEventEtR7CVector:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push 03F800000h
push 0
push 0
push eax
push edx
call near ptr _ZN20CAEScriptAudioEntity24ProcessMissionAudioEventEtR7CVectorP9CPhysicalff
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
