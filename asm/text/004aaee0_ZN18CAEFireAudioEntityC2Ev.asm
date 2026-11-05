.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV18CAEFireAudioEntity:byte
public _ZN18CAEFireAudioEntityC2Ev
.text segment byte public use32 'CODE'
_ZN18CAEFireAudioEntityC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax], offset _ZTV18CAEFireAudioEntity
mov dword ptr [eax + 084h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
