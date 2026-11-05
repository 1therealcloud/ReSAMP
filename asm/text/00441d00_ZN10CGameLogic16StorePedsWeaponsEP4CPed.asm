.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic16SavedWeaponSlotsE:byte
extern unk_96ab24:byte
public _ZN10CGameLogic16StorePedsWeaponsEP4CPed
public loc_441d11
.text segment byte public use32 'CODE'
_ZN10CGameLogic16StorePedsWeaponsEP4CPed:
mov edx, dword ptr [esp + 4]
push esi
mov eax, offset _ZN10CGameLogic16SavedWeaponSlotsE
add edx, 05A0h
push edi
loc_441d11:
mov edi, eax
mov esi, edx
add eax, 01Ch
mov ecx, 7
add edx, 01Ch
cmp eax, offset unk_96ab24
rep movsd
jl short loc_441d11
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
