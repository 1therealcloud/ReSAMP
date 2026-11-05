.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__IsSphereVisible:near
extern CTask_86E22C__constructor:near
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
extern _ZN30CPedGroupDefaultTaskAllocators22ms_standStillAllocatorE:byte
extern _ZN5CTasknwEj:near
extern _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity:near
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _eh_handler_5fce80:near
extern _rand:near
extern _twoPi:byte
extern fOne:byte
extern sub_5f8020:near
extern sub_616860:near
extern unk_858b8c:byte
extern unk_858c7c:byte
extern unk_858cc4:byte
extern unk_858ee8:byte
extern unk_86c850:byte
public _ZNK15CPedGroupPlacer14PlaceChatGroupE8ePedTypeiRK7CVectori
public loc_5fcea8
public loc_5fceaf
public loc_5fcf15
public loc_5fcf18
public loc_5fcf50
public loc_5fcf80
public loc_5fd04c
public loc_5fd081
public loc_5fd0e3
public loc_5fd0f1
public loc_5fd0fc
public loc_5fd101
public loc_5fd10f
public loc_5fd117
public loc_5fd154
public loc_5fd156
public loc_5fd1bf
public loc_5fd1cb
public loc_5fd1cd
public loc_5fd1ea
public loc_5fd1f0
public loc_5fd202
public loc_5fd209
public loc_5fd272
public loc_5fd274
public loc_5fd2a0
public loc_5fd2e7
public loc_5fd2e9
public loc_5fd310
public loc_5fd312
public loc_5fd315
.text segment byte public use32 'CODE'
_ZNK15CPedGroupPlacer14PlaceChatGroupE8ePedTypeiRK7CVectori:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5fce80
push eax
mov dword ptr fs:[0], esp
sub esp, 080h
push edi
mov edi, dword ptr [esp + 098h]
cmp edi, 2
jge short loc_5fceaf
loc_5fcea8:
xor al, al
jmp near ptr loc_5fd315
loc_5fceaf:
call near ptr _ZN10CPedGroups8AddGroupEv
test eax, eax
mov dword ptr [esp + 014h], eax
jl short loc_5fcea8
fild dword ptr [esp + 098h]
push ebx
mov ebx, dword ptr [esp + 0A0h]
push ebp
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
push ebx
call near ptr CCamera__IsSphereVisible
test al, al
je short loc_5fcf50
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 014h]
add esp, 4
test ecx, ecx
je short loc_5fcf15
lea eax, [ecx + 030h]
jmp short loc_5fcf18
loc_5fcf15:
add eax, 4
loc_5fcf18:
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
fstp dword ptr [esp + 02Ch]
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_86c850]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
je near ptr loc_5fd202
loc_5fcf50:
push 1
push 1
push 1
push 0
push -1
push esi
push ebx
call near ptr sub_616860
add esp, 01Ch
test al, al
je near ptr loc_5fd202
xor ebp, ebp
xor esi, esi
test edi, edi
mov dword ptr [esp + 024h], ebp
mov dword ptr [esp + 014h], esi
jle near ptr loc_5fd1ea
loc_5fcf80:
call near ptr _rand
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858ee8]
fsub dword ptr ds:[unk_858cc4]
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 028h]
call near ptr _rand
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
push 0
lea eax, [esp + 017h]
push eax
fmul dword ptr ds:[unk_858c7c]
sub esp, 0Ch
fmul dword ptr ds:[unk_858ee8]
fsub dword ptr ds:[unk_858cc4]
fmul dword ptr [esp + 030h]
fstp dword ptr [esp + 040h]
fild dword ptr [esp + 028h]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [esp + 03Ch]
fld dword ptr [esp + 040h]
fadd dword ptr [esp + 030h]
fld st(1)
fcos
fmul st(0), st(1)
fstp dword ptr [esp + 040h]
fxch st(1)
fsin
fmul st(0), st(1)
fstp dword ptr [esp + 03Ch]
fstp st(0)
fld dword ptr [ebx + 8]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 03Ch]
fadd dword ptr [ebx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 040h]
fadd dword ptr [ebx]
fstp dword ptr [esp]
call near ptr _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
mov al, byte ptr [esp + 027h]
fadd dword ptr ds:[fOne]
add esp, 014h
test al, al
je near ptr loc_5fd1cb
fcom dword ptr [ebx + 8]
fnstsw ax
test ah, 5
jp short loc_5fd04c
fstp st(0)
fld dword ptr [ebx + 8]
loc_5fd04c:
test esi, esi
fld dword ptr [esp + 028h]
fadd dword ptr [ebx + 4]
fld dword ptr [esp + 02Ch]
fadd dword ptr [ebx]
fstp dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
fstp dword ptr [esp + 03Ch]
jne short loc_5fd081
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esp + 040h], ecx
mov dword ptr [esp + 044h], edx
mov dword ptr [esp + 048h], eax
loc_5fd081:
mov ecx, dword ptr [esp + 0A0h]
add ecx, -7
push ecx
call near ptr _ZN11CPopulation20ChooseGangOccupationEi
mov esi, eax
mov edx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 01Ch]
add esp, 4
test eax, eax
je near ptr loc_5fd1cd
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
loc_5fd0e3:
mov ecx, dword ptr [esp + edx*4 + 06Ch]
test ecx, ecx
je short loc_5fd10f
xor eax, eax
test ebp, ebp
jle short loc_5fd0fc
loc_5fd0f1:
cmp ecx, dword ptr [esp + eax*4 + 04Ch]
je short loc_5fd10f
inc eax
cmp eax, ebp
jl short loc_5fd0f1
loc_5fd0fc:
mov byte ptr [esp + 012h], 1
loc_5fd101:
mov eax, dword ptr [esp + 014h]
test eax, eax
jne short loc_5fd117
mov cl, 1
mov al, cl
jmp short loc_5fd156
loc_5fd10f:
inc edx
cmp edx, 9
jl short loc_5fd0e3
jmp short loc_5fd101
loc_5fd117:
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
jp short loc_5fd154
mov al, 1
jmp short loc_5fd156
loc_5fd154:
xor al, al
loc_5fd156:
mov dl, byte ptr [esp + 012h]
test dl, dl
jne short loc_5fd1cd
test cl, cl
je short loc_5fd1cd
test al, al
je short loc_5fd1cd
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
je short loc_5fd1bf
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [ebx + 4]
push ecx
mov ecx, dword ptr [ebx]
push edx
push eax
mov dword ptr [esp + ebp*4 + 058h], esi
inc ebp
push ecx
mov dword ptr [esp + 034h], ebp
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fst dword ptr [esi + 0558h]
fstp dword ptr [esi + 055Ch]
mov esi, dword ptr [esi + 018h]
push 0
push esi
call near ptr _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi
add esp, 018h
jmp short loc_5fd1cd
loc_5fd1bf:
push 0
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
jmp short loc_5fd1cd
loc_5fd1cb:
fstp st(0)
loc_5fd1cd:
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 0A4h]
inc esi
cmp esi, eax
mov dword ptr [esp + 014h], esi
jl near ptr loc_5fcf80
cmp ebp, 1
jge short loc_5fd209
loc_5fd1ea:
xor esi, esi
test ebp, ebp
jle short loc_5fd202
loc_5fd1f0:
mov edx, dword ptr [esp + esi*4 + 04Ch]
push edx
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
inc esi
cmp esi, ebp
jl short loc_5fd1f0
loc_5fd202:
xor al, al
jmp near ptr loc_5fd312
loc_5fd209:
mov esi, dword ptr [esp + 020h]
imul esi, esi, 02D4h
add esi, offset _ZN10CPedGroups9ms_groupsE
lea ebx, [esi + 030h]
push offset _ZN30CPedGroupDefaultTaskAllocators22ms_standStillAllocatorE
mov ecx, ebx
call near ptr _ZN21CPedGroupIntelligence23SetDefaultTaskAllocatorEPK29CPedGroupDefaultTaskAllocator
lea ebp, [esi + 8]
mov esi, dword ptr [esp + 04Ch]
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
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 098h], 0
je short loc_5fd272
mov ecx, dword ptr [esp + 020h]
push 1
push ecx
mov ecx, eax
call near ptr CTask_86E22C__constructor
jmp short loc_5fd274
loc_5fd272:
xor eax, eax
loc_5fd274:
mov ecx, dword ptr [esi + 047Ch]
push 0
push 3
push eax
add ecx, 4
mov dword ptr [esp + 0A4h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov eax, dword ptr [esp + 024h]
mov esi, 1
cmp eax, esi
jle short loc_5fd310
nop
loc_5fd2a0:
mov edi, dword ptr [esp + esi*4 + 04Ch]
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
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 098h], 1
je short loc_5fd2e7
mov edx, dword ptr [esp + 020h]
push 0
push edx
mov ecx, eax
call near ptr CTask_86E22C__constructor
jmp short loc_5fd2e9
loc_5fd2e7:
xor eax, eax
loc_5fd2e9:
mov ecx, dword ptr [edi + 047Ch]
push 0
push 3
push eax
add ecx, 4
mov dword ptr [esp + 0A4h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov eax, dword ptr [esp + 024h]
inc esi
cmp esi, eax
jl short loc_5fd2a0
loc_5fd310:
mov al, 1
loc_5fd312:
pop esi
pop ebp
pop ebx
loc_5fd315:
mov ecx, dword ptr [esp + 084h]
pop edi
mov dword ptr fs:[0], ecx
add esp, 08Ch
ret 010h
db 090h,090h,090h
.text ends
end
