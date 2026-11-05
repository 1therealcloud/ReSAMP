.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern _ZNK7CWanted17CanCopJoinPursuitEP7CCopPed:near
public sub_66b160
public loc_66b187
public loc_66b1aa
.text segment byte public use32 'CODE'
sub_66b160:
push esi
push -1
mov esi, ecx
call near ptr _Z16FindPlayerWantedi
mov ecx, dword ptr [eax + 02Ch]
add esp, 4
test ecx, ecx
jle short loc_66b1aa
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_66b187
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 044Fh
je short loc_66b1aa
loc_66b187:
mov ecx, dword ptr [esp + 8]
push ecx
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZNK7CWanted17CanCopJoinPursuitEP7CCopPed
test al, al
je short loc_66b1aa
mov eax, 1
pop esi
ret 4
loc_66b1aa:
xor eax, eax
pop esi
ret 4
.text ends
end
