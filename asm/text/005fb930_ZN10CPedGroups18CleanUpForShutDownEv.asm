.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CPedGroupMembership12RemoveMemberEi:near
extern sub_5f7350:near
extern unk_c09928:byte
public _ZN10CPedGroups18CleanUpForShutDownEv
public loc_5fb941
public loc_5fb946
public loc_5fb954
.text segment byte public use32 'CODE'
_ZN10CPedGroups18CleanUpForShutDownEv:
push ecx
push ebp
push esi
push edi
mov edi, offset unk_c09928
mov dword ptr [esp + 0Ch], 8
loc_5fb941:
xor esi, esi
lea ebp, [edi + 4]
loc_5fb946:
cmp dword ptr [ebp], 0
je short loc_5fb954
push esi
mov ecx, edi
call near ptr _ZN19CPedGroupMembership12RemoveMemberEi
loc_5fb954:
inc esi
add ebp, 4
cmp esi, 8
jl short loc_5fb946
lea ecx, [edi + 028h]
call near ptr sub_5f7350
mov eax, dword ptr [esp + 0Ch]
mov byte ptr [edi + 02C8h], 0
add edi, 02D4h
dec eax
mov dword ptr [esp + 0Ch], eax
jne short loc_5fb941
pop edi
pop esi
pop ebp
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
