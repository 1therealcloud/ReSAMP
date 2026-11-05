.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CWaterCannonAudioEntityD2Ev:near
public _ZN12CWaterCannonD2Ev
.text segment byte public use32 'CODE'
_ZN12CWaterCannonD2Ev:
add ecx, 032Ch
jmp near ptr _ZN23CWaterCannonAudioEntityD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
