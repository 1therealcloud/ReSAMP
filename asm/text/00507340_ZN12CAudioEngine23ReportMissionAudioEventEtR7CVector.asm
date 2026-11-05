.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEScriptAudioEntity23ReportMissionAudioEventEtR7CVector:near
public _ZN12CAudioEngine23ReportMissionAudioEventEtR7CVector
.text segment byte public use32 'CODE'
_ZN12CAudioEngine23ReportMissionAudioEventEtR7CVector:
add ecx, 02A0h
jmp near ptr _ZN20CAEScriptAudioEntity23ReportMissionAudioEventEtR7CVector
db 090h,090h,090h,090h,090h
.text ends
end
