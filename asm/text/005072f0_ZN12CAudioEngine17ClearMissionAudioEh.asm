.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEScriptAudioEntity17ClearMissionAudioEh:near
public _ZN12CAudioEngine17ClearMissionAudioEh
.text segment byte public use32 'CODE'
_ZN12CAudioEngine17ClearMissionAudioEh:
add ecx, 02A0h
jmp near ptr _ZN20CAEScriptAudioEntity17ClearMissionAudioEh
db 090h,090h,090h,090h,090h
.text ends
end
