.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
public _ZNK21CEventLeaderEntryExit15AffectsPedGroupEP9CPedGroup
public loc_4b23c4
.text segment byte public use32 'CODE'
_ZNK21CEventLeaderEntryExit15AffectsPedGroupEP9CPedGroup:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_4b23c4
mov ecx, dword ptr [esp + 8]
add ecx, 8
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
cmp eax, dword ptr [esi + 0Ch]
jne short loc_4b23c4
mov eax, 1
pop esi
ret 4
loc_4b23c4:
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
