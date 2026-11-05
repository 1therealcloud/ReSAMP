.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19FurnitureSubGroup_c11GetRandomIdEh:near
public sub_591170
public loc_591180
public loc_59118c
public loc_591192
.text segment byte public use32 'CODE'
sub_591170:
mov ecx, dword ptr [ecx]
test ecx, ecx
je short loc_59118c
mov eax, dword ptr [esp + 4]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_591180:
cmp dword ptr [ecx + 8], eax
je short loc_591192
mov ecx, dword ptr [ecx + 4]
test ecx, ecx
jne short loc_591180
loc_59118c:
or eax, 0FFFFFFFFh
ret 8
loc_591192:
mov eax, dword ptr [esp + 8]
push eax
call near ptr _ZN19FurnitureSubGroup_c11GetRandomIdEh
ret 8
db 090h
.text ends
end
