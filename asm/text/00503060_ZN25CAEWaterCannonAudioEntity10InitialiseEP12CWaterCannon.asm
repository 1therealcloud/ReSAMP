.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN25CAEWaterCannonAudioEntity10InitialiseEP12CWaterCannon
.text segment byte public use32 'CODE'
_ZN25CAEWaterCannonAudioEntity10InitialiseEP12CWaterCannon:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 4], eax
xor eax, eax
push esi
mov esi, eax
lea edx, [ecx + 080h]
mov dword ptr [edx], esi
mov dword ptr [edx + 4], esi
mov dword ptr [edx + 8], esi
mov byte ptr [ecx + 07Dh], al
mov dword ptr [esp + 4], eax
mov dword ptr [esp + 8], eax
mov dword ptr [esp + 0Ch], eax
mov dword ptr [ecx + 08Ch], eax
mov byte ptr [ecx + 07Ch], 1
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h
.text ends
end
