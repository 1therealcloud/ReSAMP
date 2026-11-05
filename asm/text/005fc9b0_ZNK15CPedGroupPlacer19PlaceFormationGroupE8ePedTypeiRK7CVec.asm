.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__IsSphereVisible:near
extern CPlaceable__SetPosition:near
extern CPlaceable__SetPositionVector:near
extern CTask_86E22C__constructor:near
extern CVector__Add:near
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
extern _ZN30CPedGroupDefaultTaskAllocators26ms_followAnyMeansAllocatorE:byte
extern _ZN5CTasknwEj:near
extern _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity:near
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _eh_handler_5fc9b0:near
extern fOne:byte
extern sub_5f8020:near
extern sub_616860:near
extern unk_86c850:byte
extern unk_c196e8:byte
extern unk_c196ec:byte
public _ZNK15CPedGroupPlacer19PlaceFormationGroupE8ePedTypeiRK7CVectori
public loc_5fc9f1
public loc_5fca26
public loc_5fca29
public loc_5fca5d
public loc_5fcaae
public loc_5fcab5
public loc_5fcaca
public loc_5fcace
public loc_5fcb31
public loc_5fcba1
public loc_5fcbb0
public loc_5fcc28
public loc_5fcc2b
public loc_5fcc52
public loc_5fcc55
public loc_5fcca7
public loc_5fccab
public loc_5fccc1
public loc_5fccce
public loc_5fccef
public loc_5fccf8
public loc_5fccfb
public loc_5fcd44
public loc_5fcd6d
public loc_5fcd74
public loc_5fcda0
public loc_5fcdb2
public loc_5fcdb9
public loc_5fcdbb
public loc_5fcde6
public loc_5fce2d
public loc_5fce2f
public loc_5fce56
public loc_5fce58
.text segment byte public use32 'CODE'
_ZNK15CPedGroupPlacer19PlaceFormationGroupE8ePedTypeiRK7CVectori:
push -1
push offset _eh_handler_5fc9b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 080h
call near ptr _ZN10CPedGroups8AddGroupEv
test eax, eax
mov dword ptr [esp + 010h], eax
jge short loc_5fc9f1
xor al, al
mov ecx, dword ptr [esp + 080h]
mov dword ptr fs:[0], ecx
add esp, 08Ch
ret 010h
loc_5fc9f1:
push ebx
mov ebx, dword ptr [esp + 09Ch]
push ebp
push esi
push edi
push 040400000h
push ebx
mov ecx, offset TheCamera
call near ptr CCamera__IsSphereVisible
test al, al
je short loc_5fca5d
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 014h]
add esp, 4
test ecx, ecx
je short loc_5fca26
lea eax, [ecx + 030h]
jmp short loc_5fca29
loc_5fca26:
add eax, 4
loc_5fca29:
fld dword ptr [ebx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ebx]
fsub dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fsqrt
fstp dword ptr [esp + 024h]
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_86c850]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
je short loc_5fcaae
loc_5fca5d:
mov ebp, 1
push ebp
push ebp
push ebp
push 0
push -1
push 040400000h
push ebx
call near ptr sub_616860
add esp, 01Ch
test al, al
je short loc_5fcaae
fld dword ptr [ebx + 8]
mov edx, dword ptr [ebx]
fadd dword ptr ds:[fOne]
push 0
lea eax, [esp + 016h]
push eax
push ecx
mov ecx, dword ptr [ebx + 4]
fstp dword ptr [esp]
push ecx
push edx
call near ptr _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
fadd dword ptr ds:[fOne]
mov al, byte ptr [esp + 026h]
add esp, 014h
test al, al
jne short loc_5fcab5
fstp st(0)
loc_5fcaae:
xor al, al
jmp near ptr loc_5fce58
loc_5fcab5:
fcom dword ptr [ebx + 8]
fnstsw ax
test ah, 5
jp short loc_5fcaca
mov eax, dword ptr [ebx + 8]
fstp st(0)
mov dword ptr [esp + 01Ch], eax
jmp short loc_5fcace
loc_5fcaca:
fstp dword ptr [esp + 01Ch]
loc_5fcace:
mov esi, dword ptr [esp + 0A0h]
lea eax, [esi - 7]
push eax
call near ptr _ZN11CPopulation20ChooseGangOccupationEi
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 01Ch]
add esp, 4
test edx, edx
je short loc_5fcaae
mov ecx, dword ptr [ebx]
fld dword ptr [ebx + 4]
mov edx, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 038h]
mov dword ptr [esp + 034h], ecx
push 0
lea ecx, [esp + 038h]
push ecx
push eax
push esi
mov dword ptr [esp + 04Ch], edx
call near ptr _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb
mov edi, eax
add esp, 010h
test edi, edi
je short loc_5fcaae
cmp dword ptr [esp + 0A4h], 1
mov dword ptr [esp + 070h], edi
mov dword ptr [esp + 014h], ebp
mov dword ptr [esp + 024h], ebp
jg short loc_5fcbb0
loc_5fcb31:
mov esi, dword ptr [esp + 020h]
imul esi, esi, 02D4h
add esi, offset _ZN10CPedGroups9ms_groupsE
lea ebx, [esi + 030h]
push offset _ZN30CPedGroupDefaultTaskAllocators26ms_followAnyMeansAllocatorE
mov ecx, ebx
call near ptr _ZN21CPedGroupIntelligence23SetDefaultTaskAllocatorEPK29CPedGroupDefaultTaskAllocator
lea ebp, [esi + 8]
mov esi, dword ptr [esp + 070h]
push esi
mov ecx, ebp
call near ptr _ZN19CPedGroupMembership9SetLeaderEP4CPed
mov ecx, ebp
call near ptr _ZN19CPedGroupMembership7ProcessEv
mov ecx, ebx
call near ptr _ZN21CPedGroupIntelligence7ProcessEv
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 098h], 0
je near ptr loc_5fcdb9
mov ecx, dword ptr [esp + 020h]
push 1
push ecx
mov ecx, eax
call near ptr CTask_86E22C__constructor
jmp near ptr loc_5fcdbb
loc_5fcba1:
mov esi, dword ptr [esp + 0A0h]
jmp short loc_5fcbb0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5fcbb0:
lea eax, [esi - 7]
push eax
call near ptr _ZN11CPopulation20ChooseGangOccupationEi
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 01Ch]
add esp, 4
test edx, edx
je near ptr loc_5fcd74
mov edx, dword ptr [ebx]
fld dword ptr [ebx + 4]
mov ecx, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 044h]
mov dword ptr [esp + 040h], edx
push 0
lea edx, [esp + 044h]
push edx
push eax
push esi
mov dword ptr [esp + 058h], ecx
call near ptr _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb
mov esi, eax
add esp, 010h
test esi, esi
je near ptr loc_5fcd74
fld dword ptr [ebp*8 + unk_c196ec]
mov eax, dword ptr [edi + 014h]
test eax, eax
fld dword ptr [ebp*8 + unk_c196e8]
fstp dword ptr [esp + 04Ch]
mov dword ptr [esp + 054h], 0
fstp dword ptr [esp + 050h]
je short loc_5fcc28
add eax, 030h
jmp short loc_5fcc2b
loc_5fcc28:
lea eax, [edi + 4]
loc_5fcc2b:
lea ecx, [esp + 04Ch]
push ecx
push eax
lea edx, [esp + 06Ch]
push edx
call near ptr CVector__Add
add esp, 0Ch
push eax
mov ecx, esi
call near ptr CPlaceable__SetPositionVector
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5fcc52
add eax, 030h
jmp short loc_5fcc55
loc_5fcc52:
lea eax, [esi + 4]
loc_5fcc55:
mov ebx, dword ptr [eax]
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push 0
mov dword ptr [esp + 034h], eax
fld dword ptr [esp + 034h]
fadd dword ptr ds:[fOne]
lea ecx, [esp + 017h]
push ecx
push ecx
fstp dword ptr [esp]
push ebp
push ebx
mov dword ptr [esp + 03Ch], ebx
mov dword ptr [esp + 040h], ebp
call near ptr _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
fadd dword ptr ds:[fOne]
fld dword ptr [esp + 044h]
add esp, 014h
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5fcca7
mov edx, dword ptr [esp + 030h]
fstp st(0)
mov dword ptr [esp + 018h], edx
jmp short loc_5fccab
loc_5fcca7:
fstp dword ptr [esp + 018h]
loc_5fccab:
mov al, byte ptr [esp + 013h]
test al, al
jne short loc_5fccc1
push esi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
jmp near ptr loc_5fcd6d
loc_5fccc1:
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_5fccce
lea eax, [edi + 4]
loc_5fccce:
fld dword ptr [esp + 018h]
fsub dword ptr [eax + 8]
fabs
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_5fccef
push esi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
jmp short loc_5fcd6d
loc_5fccef:
test ecx, ecx
je short loc_5fccf8
add ecx, 030h
jmp short loc_5fccfb
loc_5fccf8:
lea ecx, [edi + 4]
loc_5fccfb:
mov eax, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 02Ch]
push 0
push 0
push 0
push 0
push 0
push 0
push 1
push ecx
mov dword ptr [esp + 078h], eax
mov eax, dword ptr [esp + 038h]
lea ecx, [esp + 078h]
push ecx
mov dword ptr [esp + 080h], edx
mov dword ptr [esp + 084h], eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne short loc_5fcd44
push esi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
jmp short loc_5fcd6d
loc_5fcd44:
mov edx, dword ptr [esp + 018h]
push edx
push ebp
push ebx
mov ecx, esi
call near ptr CPlaceable__SetPosition
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + eax*4 + 070h], esi
mov esi, dword ptr [esi + 018h]
inc eax
push 0
push esi
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi
add esp, 8
loc_5fcd6d:
mov ebx, dword ptr [esp + 0A8h]
loc_5fcd74:
mov ebp, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 0A4h]
inc ebp
cmp ebp, eax
mov dword ptr [esp + 024h], ebp
jl near ptr loc_5fcba1
mov edi, dword ptr [esp + 014h]
cmp edi, 1
jge near ptr loc_5fcb31
xor esi, esi
test edi, edi
jle short loc_5fcdb2
nop
loc_5fcda0:
mov eax, dword ptr [esp + esi*4 + 070h]
push eax
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
inc esi
cmp esi, edi
jl short loc_5fcda0
loc_5fcdb2:
xor al, al
jmp near ptr loc_5fce58
loc_5fcdb9:
xor eax, eax
loc_5fcdbb:
mov ecx, dword ptr [esi + 047Ch]
push 0
push 3
push eax
add ecx, 4
mov dword ptr [esp + 0A4h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov eax, dword ptr [esp + 014h]
mov esi, 1
cmp eax, esi
jle short loc_5fce56
loc_5fcde6:
mov edi, dword ptr [esp + esi*4 + 070h]
push edi
mov ecx, ebp
call near ptr sub_5f8020
mov ecx, ebp
call near ptr _ZN19CPedGroupMembership7ProcessEv
mov ecx, ebx
call near ptr _ZN21CPedGroupIntelligence7ProcessEv
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 098h], 1
je short loc_5fce2d
mov edx, dword ptr [esp + 020h]
push 0
push edx
mov ecx, eax
call near ptr CTask_86E22C__constructor
jmp short loc_5fce2f
loc_5fce2d:
xor eax, eax
loc_5fce2f:
mov ecx, dword ptr [edi + 047Ch]
push 0
push 3
push eax
add ecx, 4
mov dword ptr [esp + 0A4h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov eax, dword ptr [esp + 014h]
inc esi
cmp esi, eax
jl short loc_5fcde6
loc_5fce56:
mov al, 1
loc_5fce58:
mov ecx, dword ptr [esp + 090h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 08Ch
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
