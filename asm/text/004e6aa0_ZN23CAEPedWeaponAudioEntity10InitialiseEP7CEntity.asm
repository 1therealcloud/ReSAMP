.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEWeaponAudioEntity10InitialiseEv:near
public _ZN23CAEPedWeaponAudioEntity10InitialiseEP7CEntity
.text segment byte public use32 'CODE'
_ZN23CAEPedWeaponAudioEntity10InitialiseEP7CEntity:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
mov dword ptr [esi + 0A4h], eax
call near ptr _ZN20CAEWeaponAudioEntity10InitialiseEv
mov byte ptr [esi + 0A0h], 1
pop esi
ret 4
db 090h,090h,090h
.text ends
end
