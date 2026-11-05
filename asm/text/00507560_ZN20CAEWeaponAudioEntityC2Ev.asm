.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV20CAEWeaponAudioEntity:byte
public _ZN20CAEWeaponAudioEntityC2Ev
.text segment byte public use32 'CODE'
_ZN20CAEWeaponAudioEntityC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax], offset _ZTV20CAEWeaponAudioEntity
mov dword ptr [eax + 084h], ecx
mov dword ptr [eax + 088h], ecx
mov dword ptr [eax + 08Ch], ecx
mov dword ptr [eax + 09Ch], ecx
mov byte ptr [eax + 07Eh], cl
mov dword ptr [eax + 090h], ecx
mov byte ptr [eax + 07Ch], cl
mov byte ptr [eax + 07Dh], cl
mov dword ptr [eax + 094h], ecx
mov dword ptr [eax + 098h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
