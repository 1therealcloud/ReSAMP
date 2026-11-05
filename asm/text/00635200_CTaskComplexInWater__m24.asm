.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexDie__ctor:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN15CTaskSimpleSwimC2EPK7CVectorP4CPed:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN5CTasknwEj:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_635200:near
extern sub_611760:near
public CTaskComplexInWater__m24
public loc_63529e
public loc_63530e
public loc_635391
public loc_6353d0
public loc_635408
.text segment byte public use32 'CODE'
CTaskComplexInWater__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_635200
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 020h]
push edi
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_6353d0
movsx eax, word ptr [esi + 022h]
push eax
call near ptr sub_611760
add esp, 4
test al, al
jne near ptr loc_6353d0
test dword ptr [esi + 0470h], 0100000h
je short loc_63529e
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 1
je near ptr loc_635408
push 0
push 0
push 0
push 0
push 0
push 040800000h
push 08Ch
push 0
push 035h
mov ecx, eax
call near ptr CTaskComplexDie__ctor
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_63529e:
push esi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_63530e
lea edi, [eax + 8]
mov ecx, edi
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
test eax, eax
je short loc_63530e
mov ecx, edi
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov ecx, dword ptr [eax + 0480h]
test ecx, ecx
je short loc_63530e
push 064h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 024h], esi
test esi, esi
mov dword ptr [esp + 01Ch], 2
je near ptr loc_635408
mov ecx, edi
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
push eax
mov ecx, esi
push 0
call near ptr _ZN15CTaskSimpleSwimC2EPK7CVectorP4CPed
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_63530e:
cmp byte ptr [esi + 0484h], 2
jne short loc_635391
mov ecx, dword ptr [esi + 047Ch]
push 0384h
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je short loc_635391
mov ecx, dword ptr [esi + 047Ch]
push 0384h
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
add eax, 0Ch
mov ecx, dword ptr [eax]
mov dword ptr [esp + 8], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 0Ch], edx
mov eax, dword ptr [eax + 8]
push 064h
mov dword ptr [esp + 014h], eax
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 3
je near ptr loc_635408
push 0
lea ecx, [esp + 0Ch]
push ecx
mov ecx, eax
call near ptr _ZN15CTaskSimpleSwimC2EPK7CVectorP4CPed
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_635391:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 4
je short loc_635408
push 0
push 041000000h
push 0Eh
push 0
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_6353d0:
push 064h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_635408
push 0
mov ecx, eax
push 0
call near ptr _ZN15CTaskSimpleSwimC2EPK7CVectorP4CPed
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_635408:
mov ecx, dword ptr [esp + 014h]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
db 090h,090h,090h
.text ends
end
