.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19FurnitureSubGroup_c12GetFurnitureEsh:near
public _ZN16FurnitureGroup_c12GetFurnitureEish
public loc_591140
public loc_59114c
public loc_591151
.text segment byte public use32 'CODE'
_ZN16FurnitureGroup_c12GetFurnitureEish:
mov ecx, dword ptr [ecx]
test ecx, ecx
je short loc_59114c
mov eax, dword ptr [esp + 4]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_591140:
cmp dword ptr [ecx + 8], eax
je short loc_591151
mov ecx, dword ptr [ecx + 4]
test ecx, ecx
jne short loc_591140
loc_59114c:
xor eax, eax
ret 0Ch
loc_591151:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push eax
push edx
call near ptr _ZN19FurnitureSubGroup_c12GetFurnitureEsh
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
