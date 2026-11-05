.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed14ProcessControlEv:near
extern _ZN7CWeapon6UpdateEP4CPed:near
public _ZN12CCivilianPed14ProcessControlEv
public loc_5ddc2b
.text segment byte public use32 'CODE'
_ZN12CCivilianPed14ProcessControlEv:
push esi
mov esi, ecx
cmp byte ptr [esi + 0484h], 3
je short loc_5ddc2b
call near ptr _ZN4CPed14ProcessControlEv
mov eax, dword ptr [esi + 01Ch]
shr eax, 6
test al, 1
jne short loc_5ddc2b
cmp dword ptr [esi + 0530h], 037h
je short loc_5ddc2b
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
push esi
lea ecx, [ecx + esi*1 + 05A0h]
call near ptr _ZN7CWeapon6UpdateEP4CPed
loc_5ddc2b:
pop esi
ret
db 090h,090h,090h
.text ends
end
