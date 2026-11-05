.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV18CAEDoorAudioEntity:byte
public _ZN7CGarageC2Ev
.text segment byte public use32 'CODE'
_ZN7CGarageC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 060h], ecx
mov dword ptr [eax + 050h], offset _ZTV18CAEDoorAudioEntity
mov dword ptr [eax + 0CCh], ecx
mov dword ptr [eax + 0D0h], ecx
mov dword ptr [eax + 0D4h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
