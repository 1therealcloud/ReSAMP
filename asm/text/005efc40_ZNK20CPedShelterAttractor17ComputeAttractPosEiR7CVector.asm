.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CPedShelterAttractor15GetDisplacementEi:near
public _ZNK20CPedShelterAttractor17ComputeAttractPosEiR7CVector
public loc_5efc8f
.text segment byte public use32 'CODE'
_ZNK20CPedShelterAttractor17ComputeAttractPosEiR7CVector:
sub esp, 0Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_5efc8f
mov eax, dword ptr [esp + 014h]
push eax
call near ptr _ZN20CPedShelterAttractor15GetDisplacementEi
fld dword ptr [eax]
fadd dword ptr [esi + 05Ch]
mov ecx, dword ptr [esp + 01Ch]
add esp, 4
fstp dword ptr [esp + 4]
mov edx, dword ptr [esp + 4]
fld dword ptr [eax + 4]
fadd dword ptr [esi + 060h]
fstp dword ptr [esp + 8]
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 8]
fadd dword ptr [esi + 064h]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 8], edx
loc_5efc8f:
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
