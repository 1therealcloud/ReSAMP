.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv
public loc_5f6aae
public loc_5f6ab6
public loc_5f6abe
public loc_5f6ac6
public loc_5f6ace
public loc_5f6ad6
public loc_5f6ade
.text segment byte public use32 'CODE'
_ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv:
mov edx, dword ptr [ecx + 4]
xor eax, eax
test edx, edx
je short loc_5f6aae
mov eax, 1
loc_5f6aae:
mov edx, dword ptr [ecx + 8]
test edx, edx
je short loc_5f6ab6
inc eax
loc_5f6ab6:
mov edx, dword ptr [ecx + 0Ch]
test edx, edx
je short loc_5f6abe
inc eax
loc_5f6abe:
mov edx, dword ptr [ecx + 010h]
test edx, edx
je short loc_5f6ac6
inc eax
loc_5f6ac6:
mov edx, dword ptr [ecx + 014h]
test edx, edx
je short loc_5f6ace
inc eax
loc_5f6ace:
mov edx, dword ptr [ecx + 018h]
test edx, edx
je short loc_5f6ad6
inc eax
loc_5f6ad6:
mov edx, dword ptr [ecx + 01Ch]
test edx, edx
je short loc_5f6ade
inc eax
loc_5f6ade:
ret
db 090h
.text ends
end
