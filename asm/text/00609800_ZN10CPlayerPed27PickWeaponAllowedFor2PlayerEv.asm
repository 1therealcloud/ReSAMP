.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWeapon19CanBeUsedFor2PlayerEv:near
public _ZN10CPlayerPed27PickWeaponAllowedFor2PlayerEv
public loc_609829
.text segment byte public use32 'CODE'
_ZN10CPlayerPed27PickWeaponAllowedFor2PlayerEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0480h]
movsx eax, byte ptr [eax + 020h]
imul eax, eax, 01Ch
lea ecx, [eax + esi*1 + 05A0h]
call near ptr _ZN7CWeapon19CanBeUsedFor2PlayerEv
test al, al
jne short loc_609829
mov ecx, dword ptr [esi + 0480h]
mov byte ptr [ecx + 020h], al
loc_609829:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
