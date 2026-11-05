.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV27CAEPoliceScannerAudioEntity:byte
public _ZN7CWantedC2Ev
.text segment byte public use32 'CODE'
_ZN7CWantedC2Ev:
mov eax, ecx
mov dword ptr [eax + 022Ch], 0
mov dword ptr [eax + 021Ch], offset _ZTV27CAEPoliceScannerAudioEntity
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
