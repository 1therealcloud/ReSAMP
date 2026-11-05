.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__IsSphereVisible:near
extern CTask_86E22C__constructor:near
extern CTask_8700D4__constructor:near
extern TheCamera:byte
extern _Z13FindPlayerPedi:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPedGroups8AddGroupEv:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern _ZN11CPopulation20ChooseGangOccupationEi:near
extern _ZN11CPopulation25PedCreationDistMultiplierEv:near
extern _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb:near
extern _ZN11CPopulation9RemovePedEP4CPed:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi:near
extern _ZN19CPedGroupMembership7ProcessEv:near
extern _ZN19CPedGroupMembership9SetLeaderEP4CPed:near
extern _ZN21CPedGroupIntelligence23SetDefaultTaskAllocatorEPK29CPedGroupDefaultTaskAllocator:near
extern _ZN21CPedGroupIntelligence7ProcessEv:near
extern _ZN30CPedGroupDefaultTaskAllocators18ms_randomAllocatorE:byte
extern _ZN5CTasknwEj:near
extern _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity:near
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern __ftol2:near
extern _eh_handler_5fd330:near
extern _rand:near
extern _twoPi:byte
extern fOne:byte
extern sub_5f8020:near
extern sub_616860:near
extern unk_858b14:byte
extern unk_858b8c:byte
extern unk_858c7c:byte
extern unk_858cc4:byte
extern unk_858ee8:byte
extern unk_859000:byte
extern unk_86c850:byte
extern unk_86fcb0:byte
public _ZNK15CPedGroupPlacer16PlaceRandomGroupE8ePedTypeiRK7CVectori
public loc_5fd358
public loc_5fd35f
public loc_5fd3c5
public loc_5fd3c8
public loc_5fd401
public loc_5fd431
public loc_5fd4fe
public loc_5fd534
public loc_5fd596
public loc_5fd5a4
public loc_5fd5af
public loc_5fd5b4
public loc_5fd5c2
public loc_5fd5ca
public loc_5fd607
public loc_5fd609
public loc_5fd673
public loc_5fd67f
public loc_5fd681
public loc_5fd69e
public loc_5fd6a4
public loc_5fd6b6
public loc_5fd6bd
public loc_5fd6f0
public loc_5fd702
public loc_5fd70e
public loc_5fd774
public loc_5fd7c3
public loc_5fd7c5
public loc_5fd7f0
public loc_5fd7f2
public loc_5fd7f5
.text segment byte public use32 'CODE'
_ZNK15CPedGroupPlacer16PlaceRandomGroupE8ePedTypeiRK7CVectori:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5fd330
push eax
mov dword ptr fs:[0], esp
sub esp, 080h
push edi
mov edi, dword ptr [esp + 098h]
cmp edi, 2
jge short loc_5fd35f
loc_5fd358:
xor al, al
jmp near ptr loc_5fd7f5
loc_5fd35f:
call near ptr _ZN10CPedGroups8AddGroupEv
test eax, eax
mov dword ptr [esp + 020h], eax
jl short loc_5fd358
fild dword ptr [esp + 098h]
push ebx
push ebp
mov ebp, dword ptr [esp + 0A4h]
fdivr dword ptr ds:[_twoPi]
push esi
mov ecx, offset TheCamera
fst dword ptr [esp + 018h]
fcos
fsubr dword ptr ds:[fOne]
fdivr dword ptr ds:[unk_858b8c]
fsqrt
fstp dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 01Ch]
push esi
push ebp
call near ptr CCamera__IsSphereVisible
test al, al
je short loc_5fd401
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 014h]
add esp, 4
test ecx, ecx
je short loc_5fd3c5
lea eax, [ecx + 030h]
jmp short loc_5fd3c8
loc_5fd3c5:
add eax, 4
loc_5fd3c8:
fld dword ptr [ebp + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ebp]
fsub dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fsqrt
fstp dword ptr [esp + 028h]
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_86c850]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
je near ptr loc_5fd6b6
loc_5fd401:
push 1
push 1
push 1
push 0
push -1
push esi
push ebp
call near ptr sub_616860
add esp, 01Ch
test al, al
je near ptr loc_5fd6b6
xor ebx, ebx
xor esi, esi
test edi, edi
mov dword ptr [esp + 020h], ebx
mov dword ptr [esp + 014h], esi
jle near ptr loc_5fd69e
loc_5fd431:
call near ptr _rand
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858ee8]
fsub dword ptr ds:[unk_858cc4]
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
call near ptr _rand
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
push 0
lea eax, [esp + 017h]
fmul dword ptr ds:[unk_858c7c]
push eax
sub esp, 0Ch
fmul dword ptr ds:[unk_858ee8]
fsub dword ptr ds:[unk_858cc4]
fmul dword ptr [esp + 030h]
fstp dword ptr [esp + 03Ch]
fild dword ptr [esp + 028h]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [esp + 038h]
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 030h]
fld st(1)
fcos
fmul st(0), st(1)
fstp dword ptr [esp + 03Ch]
fxch st(1)
fsin
fmul st(0), st(1)
fstp dword ptr [esp + 038h]
fstp st(0)
fld dword ptr [ebp + 8]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 038h]
fadd dword ptr [ebp + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 03Ch]
fadd dword ptr [ebp]
fstp dword ptr [esp]
call near ptr _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
mov al, byte ptr [esp + 027h]
fadd dword ptr ds:[fOne]
add esp, 014h
test al, al
je near ptr loc_5fd67f
fcom dword ptr [ebp + 8]
fnstsw ax
test ah, 5
jp short loc_5fd4fe
fstp st(0)
fld dword ptr [ebp + 8]
loc_5fd4fe:
test esi, esi
fld dword ptr [esp + 024h]
fadd dword ptr [ebp + 4]
fld dword ptr [esp + 028h]
fadd dword ptr [ebp]
fstp dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
fstp dword ptr [esp + 03Ch]
jne short loc_5fd534
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esp + 040h], ecx
mov dword ptr [esp + 044h], edx
mov dword ptr [esp + 048h], eax
loc_5fd534:
mov ecx, dword ptr [esp + 0A0h]
add ecx, -7
push ecx
call near ptr _ZN11CPopulation20ChooseGangOccupationEi
mov esi, eax
mov edx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 01Ch]
add esp, 4
test eax, eax
je near ptr loc_5fd681
push 1
push 1
xor eax, eax
mov ecx, 9
lea edi, [esp + 074h]
rep stosd
mov edx, dword ptr [edx + 014h]
mov edx, dword ptr [edx + 024h]
push 1
lea eax, [esp + 078h]
push eax
mov ecx, edx
push 9
mov dword ptr [esp + 044h], edx
push ecx
lea edx, [esp + 04Ch]
push edx
call near ptr sub_616860
add esp, 01Ch
mov byte ptr [esp + 012h], 0
xor edx, edx
loc_5fd596:
mov ecx, dword ptr [esp + edx*4 + 06Ch]
test ecx, ecx
je short loc_5fd5c2
xor eax, eax
test ebx, ebx
jle short loc_5fd5af
loc_5fd5a4:
cmp ecx, dword ptr [esp + eax*4 + 04Ch]
je short loc_5fd5c2
inc eax
cmp eax, ebx
jl short loc_5fd5a4
loc_5fd5af:
mov byte ptr [esp + 012h], 1
loc_5fd5b4:
mov eax, dword ptr [esp + 014h]
test eax, eax
jne short loc_5fd5ca
mov cl, 1
mov al, cl
jmp short loc_5fd609
loc_5fd5c2:
inc edx
cmp edx, 9
jl short loc_5fd596
jmp short loc_5fd5b4
loc_5fd5ca:
push 0
push 0
push 0
push 0
push 0
push 0
push 1
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 054h]
push ecx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
fld dword ptr [esp + 060h]
fsub dword ptr [esp + 06Ch]
mov cl, al
add esp, 024h
fabs
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_5fd607
mov al, 1
jmp short loc_5fd609
loc_5fd607:
xor al, al
loc_5fd609:
mov dl, byte ptr [esp + 012h]
test dl, dl
jne short loc_5fd681
test cl, cl
je short loc_5fd681
test al, al
je short loc_5fd681
mov eax, dword ptr [esp + 0A0h]
push 0
lea edx, [esp + 038h]
push edx
push esi
push eax
call near ptr _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb
mov esi, eax
add esp, 010h
test esi, esi
je short loc_5fd673
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [ebp + 4]
push ecx
mov ecx, dword ptr [ebp]
push edx
push eax
mov dword ptr [esp + ebx*4 + 058h], esi
inc ebx
push ecx
mov dword ptr [esp + 030h], ebx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fst dword ptr [esi + 0558h]
fstp dword ptr [esi + 055Ch]
mov esi, dword ptr [esi + 018h]
push 0
push esi
call near ptr _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi
add esp, 018h
jmp short loc_5fd681
loc_5fd673:
push 0
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
jmp short loc_5fd681
loc_5fd67f:
fstp st(0)
loc_5fd681:
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 0A4h]
inc esi
cmp esi, eax
mov dword ptr [esp + 014h], esi
jl near ptr loc_5fd431
cmp ebx, 1
jge short loc_5fd6bd
loc_5fd69e:
xor esi, esi
test ebx, ebx
jle short loc_5fd6b6
loc_5fd6a4:
mov edx, dword ptr [esp + esi*4 + 04Ch]
push edx
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
inc esi
cmp esi, ebx
jl short loc_5fd6a4
loc_5fd6b6:
xor al, al
jmp near ptr loc_5fd7f2
loc_5fd6bd:
mov esi, dword ptr [esp + 02Ch]
imul esi, esi, 02D4h
add esi, offset _ZN10CPedGroups9ms_groupsE
lea ebx, [esi + 030h]
push offset _ZN30CPedGroupDefaultTaskAllocators18ms_randomAllocatorE
mov ecx, ebx
call near ptr _ZN21CPedGroupIntelligence23SetDefaultTaskAllocatorEPK29CPedGroupDefaultTaskAllocator
mov eax, dword ptr [esp + 020h]
xor edi, edi
test eax, eax
jle near ptr loc_5fd7f0
lea ebp, [esi + 8]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5fd6f0:
test edi, edi
jne short loc_5fd702
mov eax, dword ptr [esp + 04Ch]
push eax
mov ecx, ebp
call near ptr _ZN19CPedGroupMembership9SetLeaderEP4CPed
jmp short loc_5fd70e
loc_5fd702:
mov ecx, dword ptr [esp + edi*4 + 04Ch]
push ecx
mov ecx, ebp
call near ptr sub_5f8020
loc_5fd70e:
mov ecx, ebp
call near ptr _ZN19CPedGroupMembership7ProcessEv
mov ecx, ebx
call near ptr _ZN21CPedGroupIntelligence7ProcessEv
push 038h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 028h], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 098h], eax
je short loc_5fd774
call near ptr _rand
mov edx, dword ptr ds:[unk_86fcb0]
and eax, 0FFFFh
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
push edx
push 1
fmul dword ptr ds:[unk_858b14]
push 01388h
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
mov ecx, esi
push eax
push 4
call near ptr CTask_8700D4__constructor
loc_5fd774:
mov esi, dword ptr [esp + edi*4 + 04Ch]
mov ecx, dword ptr [esi + 047Ch]
push 0
push 4
push eax
add ecx, 4
mov dword ptr [esp + 0A4h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 098h], 1
je short loc_5fd7c3
mov ecx, dword ptr [esp + 02Ch]
push 0
push ecx
mov ecx, eax
call near ptr CTask_86E22C__constructor
jmp short loc_5fd7c5
loc_5fd7c3:
xor eax, eax
loc_5fd7c5:
mov ecx, dword ptr [esi + 047Ch]
push 0
push 3
push eax
add ecx, 4
mov dword ptr [esp + 0A4h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov eax, dword ptr [esp + 020h]
inc edi
cmp edi, eax
jl near ptr loc_5fd6f0
loc_5fd7f0:
mov al, 1
loc_5fd7f2:
pop esi
pop ebp
pop ebx
loc_5fd7f5:
mov ecx, dword ptr [esp + 084h]
pop edi
mov dword ptr fs:[0], ecx
add esp, 08Ch
ret 010h
db 090h,090h,090h
.text ends
end
