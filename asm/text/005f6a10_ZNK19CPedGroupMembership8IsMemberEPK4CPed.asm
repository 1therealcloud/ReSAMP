.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK19CPedGroupMembership8IsMemberEPK4CPed
public loc_5f6a20
public loc_5f6a32
public loc_5f6a38
.text segment byte public use32 'CODE'
_ZNK19CPedGroupMembership8IsMemberEPK4CPed:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_5f6a32
xor eax, eax
lea edx, [ecx + 4]
mov edi, edi
loc_5f6a20:
cmp dword ptr [edx], esi
je short loc_5f6a38
inc eax
add edx, 4
cmp eax, 7
jl short loc_5f6a20
cmp dword ptr [ecx + 020h], esi
je short loc_5f6a38
loc_5f6a32:
xor eax, eax
pop esi
ret 4
loc_5f6a38:
mov eax, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
