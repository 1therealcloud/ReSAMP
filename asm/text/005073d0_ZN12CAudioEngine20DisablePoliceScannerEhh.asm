.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPoliceScannerAudioEntity14DisableScannerEhh:near
public _ZN12CAudioEngine20DisablePoliceScannerEhh
.text segment byte public use32 'CODE'
_ZN12CAudioEngine20DisablePoliceScannerEhh:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push eax
push ecx
call near ptr _ZN27CAEPoliceScannerAudioEntity14DisableScannerEhh
add esp, 8
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
