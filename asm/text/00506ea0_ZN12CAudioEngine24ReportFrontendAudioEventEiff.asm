.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CAEFrontendAudioEntity13AddAudioEventEiff:near
public _ZN12CAudioEngine24ReportFrontendAudioEventEiff
.text segment byte public use32 'CODE'
_ZN12CAudioEngine24ReportFrontendAudioEventEiff:
add ecx, 0B4h
jmp near ptr _ZN22CAEFrontendAudioEntity13AddAudioEventEiff
db 090h,090h,090h,090h,090h
.text ends
end
