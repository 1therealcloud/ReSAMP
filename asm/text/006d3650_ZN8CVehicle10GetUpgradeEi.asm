.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_HYDRAULICS:byte
extern MI_NITRO_BOTTLE_SMALL:byte
extern MI_STEREO_UPGRADE:byte
extern _Z13FindUpgradeCBP8RpAtomicPv:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN18CVisibilityPlugins17GetModelInfoIndexEP8RpAtomic:near
public _ZN8CVehicle10GetUpgradeEi
public loc_6d3696
public loc_6d36bb
public loc_6d36d6
public loc_6d36f1
.text segment byte public use32 'CODE'
_ZN8CVehicle10GetUpgradeEi:
sub esp, 8
push esi
push edi
mov edi, dword ptr [esp + 014h]
lea eax, [esp + 8]
push eax
mov esi, ecx
mov ecx, dword ptr [esi + 018h]
push offset _Z13FindUpgradeCBP8RpAtomicPv
push ecx
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 018h], 0
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov eax, dword ptr [esp + 018h]
add esp, 0Ch
test eax, eax
je short loc_6d3696
push eax
call near ptr _ZN18CVisibilityPlugins17GetModelInfoIndexEP8RpAtomic
add esp, 4
pop edi
pop esi
add esp, 8
ret 4
loc_6d3696:
mov eax, edi
sub eax, 0Fh
je short loc_6d36d6
dec eax
je short loc_6d36bb
dec eax
jne short loc_6d36f1
test byte ptr [esi + 042Eh], 010h
je short loc_6d36f1
movzx eax, word ptr ds:[MI_STEREO_UPGRADE]
pop edi
pop esi
add esp, 8
ret 4
loc_6d36bb:
test dword ptr [esi + 038Ch], 020000h
je short loc_6d36f1
movzx eax, word ptr ds:[MI_HYDRAULICS]
pop edi
pop esi
add esp, 8
ret 4
loc_6d36d6:
test dword ptr [esi + 038Ch], 080000h
je short loc_6d36f1
movzx eax, word ptr ds:[MI_NITRO_BOTTLE_SMALL]
pop edi
pop esi
add esp, 8
ret 4
loc_6d36f1:
pop edi
or eax, 0FFFFFFFFh
pop esi
add esp, 8
ret 4
db 090h,090h,090h,090h
.text ends
end
