.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups9ms_groupsE:byte
extern sub_5fb790:near
extern unk_c098e0:byte
public _ZN10CPedGroups11RemoveGroupEi
public loc_5fb896
.text segment byte public use32 'CODE'
_ZN10CPedGroups11RemoveGroupEi:
mov ecx, dword ptr [esp + 4]
mov al, byte ptr [ecx + unk_c098e0]
test al, al
je short loc_5fb896
mov byte ptr [ecx + unk_c098e0], 0
imul ecx, ecx, 02D4h
add ecx, offset _ZN10CPedGroups9ms_groupsE
jmp near ptr sub_5fb790
loc_5fb896:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
