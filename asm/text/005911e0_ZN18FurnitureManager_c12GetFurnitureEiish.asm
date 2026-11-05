.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19FurnitureSubGroup_c12GetFurnitureEsh:near
public _ZN18FurnitureManager_c12GetFurnitureEiish
public loc_5911f2
public loc_5911fe
public loc_591203
.text segment byte public use32 'CODE'
_ZN18FurnitureManager_c12GetFurnitureEiish:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
mov ecx, dword ptr [ecx + eax*4]
test ecx, ecx
je short loc_5911fe
mov eax, dword ptr [esp + 8]
loc_5911f2:
cmp dword ptr [ecx + 8], eax
je short loc_591203
mov ecx, dword ptr [ecx + 4]
test ecx, ecx
jne short loc_5911f2
loc_5911fe:
xor eax, eax
ret 010h
loc_591203:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr _ZN19FurnitureSubGroup_c12GetFurnitureEsh
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
