.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEScriptAudioEntity28IsMissionAudioSampleFinishedEh:near
public CAudio__isWavEnded
.text segment byte public use32 'CODE'
CAudio__isWavEnded:
add ecx, 02A0h
jmp near ptr _ZN20CAEScriptAudioEntity28IsMissionAudioSampleFinishedEh
db 090h,090h,090h,090h,090h
.text ends
end
