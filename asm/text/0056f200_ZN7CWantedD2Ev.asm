.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPoliceScannerAudioEntityD2Ev:near
public _ZN7CWantedD2Ev
.text segment byte public use32 'CODE'
_ZN7CWantedD2Ev:
add ecx, 021Ch
jmp near ptr _ZN27CAEPoliceScannerAudioEntityD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
