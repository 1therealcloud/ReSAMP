.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _FrameSyncHierarchyRecurseNoLTM
public loc_80978b
public loc_80979b
public loc_8097ab
public loc_8097ce
.text segment byte public use32 'CODE'
_FrameSyncHierarchyRecurseNoLTM:
push ebp
mov ebp, dword ptr [esp + 8]
test ebp, ebp
je short loc_8097ce
push esi
push edi
loc_80978b:
mov esi, dword ptr [ebp + 090h]
lea edi, [ebp + 090h]
cmp esi, edi
je short loc_8097ab
loc_80979b:
lea eax, [esi - 8]
push eax
call dword ptr [eax + 010h]
mov esi, dword ptr [esi]
add esp, 4
cmp esi, edi
jne short loc_80979b
loc_8097ab:
mov al, byte ptr [ebp + 3]
and al, 0F7h
mov byte ptr [ebp + 3], al
mov eax, dword ptr [ebp + 098h]
push eax
call near ptr _FrameSyncHierarchyRecurseNoLTM
mov ebp, dword ptr [ebp + 09Ch]
add esp, 4
test ebp, ebp
jne short loc_80978b
pop edi
pop esi
loc_8097ce:
pop ebp
ret
.text ends
end
