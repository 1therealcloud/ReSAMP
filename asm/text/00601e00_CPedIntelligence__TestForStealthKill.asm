.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN4CPed15GetBonePositionER5RwV3djb:near
extern _ZN8CPedType10GetPedFlagEi:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK13CAcquaintance16GetAcquaintancesEi:near
extern dummy_4B8CA0:near
extern fOne:byte
extern fZero:byte
extern unk_8d2398:byte
public CPedIntelligence__TestForStealthKill
public loc_601e20
public loc_601e7d
public loc_601e97
public loc_601ea2
public loc_601ebd
public loc_601ec0
public loc_601eca
public loc_601f52
public loc_601fc9
public loc_60203c
.text segment byte public use32 'CODE'
CPedIntelligence__TestForStealthKill:
sub esp, 018h
push ebx
push esi
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esi + 046Ch]
test ah, 1
mov ebx, ecx
je short loc_601e20
pop esi
xor al, al
pop ebx
add esp, 018h
ret 8
loc_601e20:
push edi
push 0
push 5
lea eax, [esp + 014h]
push eax
mov ecx, esi
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
test dword ptr [esi + 046Ch], 04000000h
jne near ptr loc_60203c
fld dword ptr [esi + 0540h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp near ptr loc_60203c
mov edi, dword ptr [esi + 014h]
test edi, edi
lea eax, [edi + 030h]
jne short loc_601e7d
lea eax, [esi + 4]
loc_601e7d:
fld dword ptr [esp + 014h]
fcomp dword ptr [eax + 8]
fnstsw ax
test ah, 5
jnp near ptr loc_60203c
mov al, byte ptr [esp + 02Ch]
test al, al
je short loc_601ea2
loc_601e97:
pop edi
pop esi
mov al, 1
pop ebx
add esp, 018h
ret 8
loc_601ea2:
cmp dword ptr [esi + 0534h], 6
jge near ptr loc_60203c
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_601ebd
add ecx, 030h
jmp short loc_601ec0
loc_601ebd:
lea ecx, [eax + 4]
loc_601ec0:
test edi, edi
lea eax, [edi + 030h]
jne short loc_601eca
lea eax, [esi + 4]
loc_601eca:
push ecx
push eax
lea ecx, [esp + 020h]
push ecx
call near ptr CVector__Sub
add esp, 0Ch
lea ecx, [esp + 018h]
call near ptr CVector__MagnitudeSqr
fld dword ptr ds:[unk_8d2398]
fmul dword ptr ds:[unk_8d2398]
fcompp
fnstsw ax
test ah, 5
jnp near ptr loc_60203c
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 014h]
fld dword ptr [esp + 020h]
fmul dword ptr [edi + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [edi + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp near ptr loc_60203c
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edi, eax
test edi, edi
je short loc_601f52
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 010h]
cmp eax, 03E8h
jne short loc_601f52
mov eax, dword ptr [edi + 010h]
cmp eax, dword ptr [ebx]
je near ptr loc_60203c
loc_601f52:
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 038h]
call near ptr dummy_4B8CA0
test eax, eax
je short loc_601fc9
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 038h]
call near ptr dummy_4B8CA0
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 028h]
cmp eax, dword ptr [ebx]
jne short loc_601fc9
push ebp
lea edi, [esi + 04E0h]
push 4
mov ecx, edi
call near ptr _ZNK13CAcquaintance16GetAcquaintancesEi
mov ebp, eax
mov eax, dword ptr [ebx]
mov eax, dword ptr [eax + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
db 085h,0C5h ; test ebp, eax
pop ebp
jne near ptr loc_60203c
push 3
mov ecx, edi
call near ptr _ZNK13CAcquaintance16GetAcquaintancesEi
mov ecx, dword ptr [ebx]
mov edi, eax
mov eax, dword ptr [ecx + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
db 085h,0C7h ; test edi, eax
jne short loc_60203c
loc_601fc9:
push esi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je near ptr loc_601e97
mov ecx, dword ptr [eax + 034h]
test ecx, ecx
je near ptr loc_601e97
mov edx, dword ptr [ecx]
call dword ptr [edx + 028h]
cmp eax, dword ptr [ebx]
jne near ptr loc_601e97
add esi, 04E0h
push 4
mov ecx, esi
call near ptr _ZNK13CAcquaintance16GetAcquaintancesEi
mov edi, eax
mov eax, dword ptr [ebx]
mov eax, dword ptr [eax + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
db 085h,0C7h ; test edi, eax
jne short loc_60203c
push 3
mov ecx, esi
call near ptr _ZNK13CAcquaintance16GetAcquaintancesEi
mov ecx, dword ptr [ebx]
mov esi, eax
mov eax, dword ptr [ecx + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
db 085h,0C6h ; test esi, eax
je near ptr loc_601e97
loc_60203c:
pop edi
pop esi
xor al, al
pop ebx
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
