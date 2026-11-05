.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19FurnitureSubGroup_c11GetRandomIdEh:near
public _ZN18FurnitureManager_c11GetRandomIdEiih
public loc_591232
public loc_59123e
public loc_591244
.text segment byte public use32 'CODE'
_ZN18FurnitureManager_c11GetRandomIdEiih:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
mov ecx, dword ptr [ecx + eax*4]
test ecx, ecx
je short loc_59123e
mov eax, dword ptr [esp + 8]
loc_591232:
cmp dword ptr [ecx + 8], eax
je short loc_591244
mov ecx, dword ptr [ecx + 4]
test ecx, ecx
jne short loc_591232
loc_59123e:
or eax, 0FFFFFFFFh
ret 0Ch
loc_591244:
mov edx, dword ptr [esp + 0Ch]
push edx
call near ptr _ZN19FurnitureSubGroup_c11GetRandomIdEh
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
