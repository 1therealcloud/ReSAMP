.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _ZN10CCollision10DistToLineEPK7CVectorS2_S2_:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern fZero:byte
extern g_blendDist_:byte
extern unk_858628:byte
extern unk_858b8c:byte
extern unk_858ca0:byte
extern unk_858cc4:byte
extern unk_b6f9ac:byte
extern unk_b6f9b0:byte
extern unk_c09928:byte
public sub_60c5f0
public loc_60c667
public loc_60c6e5
public loc_60c6e8
public loc_60c758
public loc_60c75a
public loc_60c78b
public loc_60c7a0
public loc_60c7a2
public loc_60c7b6
.text segment byte public use32 'CODE'
sub_60c5f0:
sub esp, 030h
push ebx
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push esi
push edi
mov edi, dword ptr [ebx + 8]
lea eax, [esp + 024h]
push -1
xor esi, esi
push eax
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 014h], 047C34FF3h
call near ptr _Z15FindPlayerCoorsi
fld dword ptr ds:[unk_b6f9ac]
fmul dword ptr ds:[unk_858628]
add esp, 8
test edi, edi
fld dword ptr ds:[unk_b6f9b0]
fmul dword ptr ds:[unk_858628]
mov dword ptr [esp + 038h], esi
fxch st(1)
mov dword ptr [esp + 02Ch], esi
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fstp dword ptr [esp + 034h]
fstp st(0)
je near ptr loc_60c7b6
push ebp
mov ebp, edi
imul ebp, ebp, 07C4h
loc_60c667:
mov ecx, dword ptr [ebx + 4]
mov al, byte ptr [edi + ecx*1 - 1]
dec edi
sub ebp, 07C4h
test al, al
js near ptr loc_60c7a2
mov esi, dword ptr [ebx]
add esi, ebp
je near ptr loc_60c7a2
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_60c7a2
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je near ptr loc_60c7a2
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [edx + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
push esi
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
jne near ptr loc_60c7a2
cmp dword ptr [esi + 0598h], 8
je near ptr loc_60c7a2
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_60c6e5
add eax, 030h
jmp short loc_60c6e8
loc_60c6e5:
lea eax, [esi + 4]
loc_60c6e8:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 01Ch]
push ecx
mov dword ptr [esp + 028h], eax
lea edx, [esp + 038h]
push edx
lea eax, [esp + 030h]
push eax
mov dword ptr [esp + 030h], 0
call near ptr _ZN10CCollision10DistToLineEPK7CVectorS2_S2_
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 034h]
add esp, 0Ch
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 02Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
jne short loc_60c758
fsub dword ptr ds:[g_blendDist_]
fmul dword ptr ds:[unk_858cc4]
faddp st(1), st(0)
jmp short loc_60c75a
loc_60c758:
fstp st(0)
loc_60c75a:
mov eax, dword ptr [esi + 0598h]
cmp eax, 7
jl short loc_60c78b
cmp eax, 010h
jg short loc_60c78b
fmul dword ptr ds:[unk_858b8c]
fsub dword ptr ds:[unk_858ca0]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_60c78b
fstp st(0)
fld dword ptr ds:[fZero]
loc_60c78b:
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_60c7a0
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 014h], esi
jmp short loc_60c7a2
loc_60c7a0:
fstp st(0)
loc_60c7a2:
test edi, edi
jne near ptr loc_60c667
mov eax, dword ptr [esp + 014h]
pop ebp
pop edi
pop esi
pop ebx
add esp, 030h
ret
loc_60c7b6:
pop edi
mov eax, esi
pop esi
pop ebx
add esp, 030h
ret
db 090h
.text ends
end
