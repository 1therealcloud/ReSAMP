.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEScriptAudioEntity19PreloadMissionAudioEhi:near
public _ZN12CAudioEngine19PreloadMissionAudioEhi
.text segment byte public use32 'CODE'
_ZN12CAudioEngine19PreloadMissionAudioEhi:
add ecx, 02A0h
jmp near ptr _ZN20CAEScriptAudioEntity19PreloadMissionAudioEhi
db 090h,090h,090h,090h,090h
.text ends
end
