.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEScriptAudioEntity23SetMissionAudioPositionEhR7CVector:near
public _ZN12CAudioEngine23SetMissionAudioPositionEhR7CVector
.text segment byte public use32 'CODE'
_ZN12CAudioEngine23SetMissionAudioPositionEhR7CVector:
add ecx, 02A0h
jmp near ptr _ZN20CAEScriptAudioEntity23SetMissionAudioPositionEhR7CVector
db 090h,090h,090h,090h,090h
.text ends
end
