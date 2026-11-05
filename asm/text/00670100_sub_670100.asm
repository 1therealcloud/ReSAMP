.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN21CEventAcquaintancePedC2EP4CPed:near
extern _ZN21CEventAcquaintancePedD2Ev:near
extern _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv:near
extern __vt__CEventAcquaintancePedDislike:byte
extern _eh_handler_670100:near
extern fZero:byte
extern sub_669f60:near
extern sub_66af60:near
extern unk_858fe8:byte
public sub_670100
public loc_670146
public loc_670166
public loc_670172
public loc_6701a6
public loc_6701a9
public loc_670230
public loc_67023b
public loc_670250
.text segment byte public use32 'CODE'
sub_670100:
push -1
push offset _eh_handler_670100
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 028h
push ebp
mov ebp, dword ptr [esp + 03Ch]
push esi
mov esi, ecx
push ebp
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_670146
pop esi
xor al, al
pop ebp
mov ecx, dword ptr [esp + 028h]
mov dword ptr fs:[0], ecx
add esp, 034h
ret 4
loc_670146:
push ebx
push edi
lea eax, [esi + 01Ch]
push eax
lea ecx, [esp + 030h]
push ecx
push ebp
mov ecx, esi
call near ptr sub_669f60
mov eax, dword ptr [ebp + 014h]
test eax, eax
lea ebx, [eax + 030h]
jne short loc_670166
lea ebx, [ebp + 4]
loc_670166:
mov edx, dword ptr [ebp + 047Ch]
mov dword ptr [esp + 048h], edx
xor edi, edi
loc_670172:
mov eax, dword ptr [esp + 048h]
mov esi, dword ptr [eax + edi*4 + 0130h]
inc edi
test esi, esi
je near ptr loc_670230
fld dword ptr [ebx]
mov eax, dword ptr [esi + 014h]
test eax, eax
fsub dword ptr [esp + 02Ch]
fld dword ptr [ebx + 4]
fsub dword ptr [esp + 030h]
fld dword ptr [ebx + 8]
fsub dword ptr [esp + 034h]
je short loc_6701a6
add eax, 030h
jmp short loc_6701a9
loc_6701a6:
lea eax, [esi + 4]
loc_6701a9:
fld dword ptr [eax]
fsub dword ptr [esp + 02Ch]
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 030h]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 034h]
fst dword ptr [esp + 01Ch]
fmul st(0), st(1)
fld dword ptr [esp + 018h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_670230
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp short loc_670230
push esi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_670230
lea ecx, [eax + 8]
call near ptr _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv
test eax, eax
jg short loc_670250
loc_670230:
cmp edi, 010h
jl near ptr loc_670172
xor al, al
loc_67023b:
mov ecx, dword ptr [esp + 038h]
pop edi
pop ebx
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 034h
ret 4
loc_670250:
push esi
lea ecx, [esp + 018h]
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov esi, offset __vt__CEventAcquaintancePedDislike
mov dword ptr [esp + 014h], esi
mov eax, dword ptr [ebp + 047Ch]
push 0
lea ecx, [esp + 018h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 048h], 0
mov word ptr [esp + 02Ah], 03ACh
call near ptr _ZN11CEventGroup3AddER6CEventb
mov ecx, dword ptr [esp + 010h]
push ebp
call near ptr sub_66af60
lea ecx, [esp + 014h]
mov dword ptr [esp + 040h], 0FFFFFFFFh
mov dword ptr [esp + 014h], esi
call near ptr _ZN21CEventAcquaintancePedD2Ev
mov al, 1
jmp short loc_67023b
db 090h,090h,090h,090h,090h,090h
.text ends
end
