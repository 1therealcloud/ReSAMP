.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV27CAEPoliceScannerAudioEntity:byte
public _ZN27CAEPoliceScannerAudioEntityC2Ev
.text segment byte public use32 'CODE'
_ZN27CAEPoliceScannerAudioEntityC2Ev:
mov eax, ecx
mov dword ptr [eax + 010h], 0
mov dword ptr [eax], offset _ZTV27CAEPoliceScannerAudioEntity
ret
.text ends
end
