.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern _ZN19CPedGroupMembership9SetLeaderEP4CPed:near
extern _ZN7CEntity17ResolveReferencesEv:near
extern _ZN9CPedGroup7ProcessEv:near
extern unk_c09928:byte
public _ZN11CReferences24RemoveReferencesToPlayerEv
public loc_571af3
public loc_571b66
.text segment byte public use32 'CODE'
_ZN11CReferences24RemoveReferencesToPlayerEv:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_571af3
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov ecx, eax
call near ptr _ZN7CEntity17ResolveReferencesEv
loc_571af3:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_571b66
push esi
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN7CEntity17ResolveReferencesEv
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov esi, dword ptr [eax + 038h]
imul esi, esi, 02D4h
push -1
add esi, offset unk_c09928
call near ptr _Z13FindPlayerPedi
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN19CPedGroupMembership9SetLeaderEP4CPed
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0480h]
mov ecx, dword ptr [ecx + 038h]
imul ecx, ecx, 02D4h
add esp, 4
add ecx, offset _ZN10CPedGroups9ms_groupsE
pop esi
jmp near ptr _ZN9CPedGroup7ProcessEv
loc_571b66:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
