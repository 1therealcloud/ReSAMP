.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17CAEPedAudioEntity10InitialiseEP7CEntity
.text segment byte public use32 'CODE'
_ZN17CAEPedAudioEntity10InitialiseEP7CEntity:
mov eax, dword ptr [esp + 4]
mov edx, 0C2C80000h
mov dword ptr [ecx + 094h], eax
xor eax, eax
mov word ptr [ecx + 07Eh], ax
mov dword ptr [ecx + 080h], eax
mov byte ptr [ecx + 098h], al
mov dword ptr [ecx + 09Ch], eax
mov dword ptr [ecx + 084h], edx
mov dword ptr [ecx + 0A0h], eax
mov dword ptr [ecx + 088h], edx
mov dword ptr [ecx + 0150h], eax
mov dword ptr [ecx + 0154h], edx
mov dword ptr [ecx + 0158h], edx
mov byte ptr [ecx + 07Ch], 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
