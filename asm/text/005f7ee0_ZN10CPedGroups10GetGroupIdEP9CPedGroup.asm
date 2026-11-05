.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups9ms_groupsE:byte
public _ZN10CPedGroups10GetGroupIdEP9CPedGroup
public loc_5f7ef0
public loc_5f7f0c
.text segment byte public use32 'CODE'
_ZN10CPedGroups10GetGroupIdEP9CPedGroup:
push esi
mov esi, dword ptr [esp + 8]
xor eax, eax
mov edx, offset _ZN10CPedGroups9ms_groupsE
xor ecx, ecx
mov edi, edi
loc_5f7ef0:
cmp edx, esi
je short loc_5f7f0c
add ecx, 02D4h
inc eax
add edx, 02D4h
cmp ecx, 016A0h
jl short loc_5f7ef0
or eax, 0FFFFFFFFh
loc_5f7f0c:
pop esi
ret
db 090h,090h
.text ends
end
