.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPoliceScannerAudioEntity11StopScannerEh:near
public _ZN12CAudioEngine17StopPoliceScannerEh
.text segment byte public use32 'CODE'
_ZN12CAudioEngine17StopPoliceScannerEh:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZN27CAEPoliceScannerAudioEntity11StopScannerEh
pop ecx
ret 4
db 090h,090h
.text ends
end
