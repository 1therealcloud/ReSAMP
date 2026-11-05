.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
public loc_5f69d5
.text segment byte public use32 'CODE'
_ZNK19CPedGroupMembership8IsLeaderEPK4CPed:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5f69d5
cmp dword ptr [ecx + 020h], eax
jne short loc_5f69d5
mov eax, 1
ret 4
loc_5f69d5:
xor eax, eax
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
