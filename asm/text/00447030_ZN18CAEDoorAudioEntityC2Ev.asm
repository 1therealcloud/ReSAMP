.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV18CAEDoorAudioEntity:byte
public _ZN18CAEDoorAudioEntityC2Ev
.text segment byte public use32 'CODE'
_ZN18CAEDoorAudioEntityC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax], offset _ZTV18CAEDoorAudioEntity
mov dword ptr [eax + 07Ch], ecx
mov dword ptr [eax + 080h], ecx
mov dword ptr [eax + 084h], ecx
ret
db 090h,090h,090h
.text ends
end
