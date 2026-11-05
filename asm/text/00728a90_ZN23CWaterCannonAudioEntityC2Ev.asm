.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV25CAEWaterCannonAudioEntity:byte
public _ZN23CWaterCannonAudioEntityC2Ev
.text segment byte public use32 'CODE'
_ZN23CWaterCannonAudioEntityC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax], offset _ZTV25CAEWaterCannonAudioEntity
mov byte ptr [eax + 07Ch], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
