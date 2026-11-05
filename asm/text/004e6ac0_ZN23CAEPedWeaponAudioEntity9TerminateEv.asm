.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEWeaponAudioEntity9TerminateEv:near
public _ZN23CAEPedWeaponAudioEntity9TerminateEv
.text segment byte public use32 'CODE'
_ZN23CAEPedWeaponAudioEntity9TerminateEv:
xor eax, eax
mov byte ptr [ecx + 0A0h], al
mov dword ptr [ecx + 0A4h], eax
jmp near ptr _ZN20CAEWeaponAudioEntity9TerminateEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
