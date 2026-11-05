.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexWalkRoundCarWhileWandering__ctor:near
extern CheckTaskGoToPOINT:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4b96d0:near
extern sub_602350:near
public sub_4b96d0
public loc_4b9747
public loc_4b9786
public loc_4b9788
public loc_4b978b
public loc_4b978d
.text segment byte public use32 'CODE'
sub_4b96d0:
push -1
push offset _eh_handler_4b96d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 01Ch]
mov ebx, dword ptr [ebp + 014h]
test ebx, ebx
mov dword ptr [esp + 8], ecx
je near ptr loc_4b978d
mov eax, dword ptr [ecx]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
jne near ptr loc_4b978d
push esi
mov esi, dword ptr [esp + 028h]
test esi, esi
push edi
je short loc_4b978b
push esi
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je short loc_4b978b
lea edi, [esi + 0Ch]
mov esi, dword ptr [ebp + 018h]
cmp esi, 1
je short loc_4b978b
mov ebp, dword ptr [esp + 010h]
mov ecx, dword ptr [ebp]
push ecx
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_4b9747
mov esi, 6
loc_4b9747:
mov edx, dword ptr [ebp]
mov ecx, dword ptr [edx + 047Ch]
call near ptr sub_602350
push 058h
mov byte ptr [esp + 028h], al
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_4b9786
mov ecx, dword ptr [esp + 024h]
push 0
push ecx
push ebx
push edi
push esi
mov ecx, eax
call near ptr CTaskComplexWalkRoundCarWhileWandering__ctor
jmp short loc_4b9788
loc_4b9786:
xor eax, eax
loc_4b9788:
mov dword ptr [ebp + 024h], eax
loc_4b978b:
pop edi
pop esi
loc_4b978d:
mov ecx, dword ptr [esp + 0Ch]
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
.text ends
end
