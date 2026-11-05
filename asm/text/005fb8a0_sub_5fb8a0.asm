.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups9ms_groupsE:byte
extern sub_5fb7d0:near
extern unk_c098e0:byte
public sub_5fb8a0
public loc_5fb8bf
.text segment byte public use32 'CODE'
sub_5fb8a0:
mov ecx, dword ptr [esp + 4]
mov al, byte ptr [ecx + unk_c098e0]
test al, al
je short loc_5fb8bf
imul ecx, ecx, 02D4h
add ecx, offset _ZN10CPedGroups9ms_groupsE
jmp near ptr sub_5fb7d0
loc_5fb8bf:
ret
.text ends
end
