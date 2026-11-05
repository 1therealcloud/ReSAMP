.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN25CAEWaterCannonAudioEntity15ClearSplashInfoEv
.text segment byte public use32 'CODE'
_ZN25CAEWaterCannonAudioEntity15ClearSplashInfoEv:
sub esp, 0Ch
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
pop esi
add esp, 0Ch
ret
.text ends
end
