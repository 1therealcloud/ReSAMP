.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CSurfaceData__isSteepSl:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN15CTaskSimpleJump18FinishAnimLaunchCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZNK4CPed8IsPlayerEv:near
extern fOne:byte
extern fZero:byte
extern g_surfaceInfos:byte
extern unk_858c24:byte
extern unk_859060:byte
extern unk_870634:byte
public sub_67d7a0
public loc_67d819
public loc_67d820
public loc_67d827
public loc_67d85f
public loc_67d883
public loc_67d893
public loc_67d8a7
public loc_67d8b7
public loc_67d8f5
public loc_67d911
public loc_67d919
public loc_67d93e
.text segment byte public use32 'CODE'
sub_67d7a0:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 018h]
push edi
push 074h
push eax
mov edi, ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov dword ptr [edi + 028h], eax
jne short loc_67d820
mov ecx, dword ptr [esi + 018h]
push 075h
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov dword ptr [edi + 028h], eax
jne short loc_67d820
movzx edx, byte ptr [esi + 0BAh]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isSteepSl
test al, al
je short loc_67d827
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 018h]
add eax, 010h
fmul dword ptr [esi + 0580h]
fld dword ptr [eax + 4]
fmul dword ptr [esi + 057Ch]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [esi + 0578h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_67d85f
loc_67d819:
or dword ptr [esi + 0528h], 8
loc_67d820:
xor al, al
pop edi
pop esi
ret 4
loc_67d827:
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_67d85f
mov eax, dword ptr [esi + 014h]
push 040A00000h
add eax, 010h
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
push esi
mov dword ptr [ecx + 8], eax
call near ptr _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf
add esp, 014h
test al, al
je short loc_67d819
loc_67d85f:
mov ecx, dword ptr [esi + 018h]
push 2
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
test ecx, ecx
je short loc_67d883
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 5
jp short loc_67d893
loc_67d883:
mov edx, dword ptr [esi + 018h]
push 1
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov ecx, eax
loc_67d893:
test ecx, ecx
je short loc_67d8a7
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 5
jp short loc_67d8b7
loc_67d8a7:
mov eax, dword ptr [esi + 018h]
push 0
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov ecx, eax
loc_67d8b7:
test ecx, ecx
fld dword ptr ds:[fZero]
je short loc_67d8f5
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne short loc_67d8f5
fstp st(0)
fld dword ptr [ecx + 020h]
mov ecx, dword ptr [ecx + 014h]
fdiv dword ptr [ecx + 010h]
fadd dword ptr ds:[unk_870634]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_67d8f5
fsub dword ptr ds:[fOne]
loc_67d8f5:
fcomp qword ptr ds:[unk_859060]
push 041000000h
fnstsw ax
test ah, 5
jp short loc_67d911
mov edx, dword ptr [esi + 018h]
push 074h
push 0
push edx
jmp short loc_67d919
loc_67d911:
mov eax, dword ptr [esi + 018h]
push 075h
push 0
push eax
loc_67d919:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov dword ptr [edi + 028h], eax
mov eax, dword ptr [esi + 0480h]
add esp, 010h
test eax, eax
je short loc_67d93e
push 2
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
mov ecx, dword ptr [edi + 028h]
fstp dword ptr [ecx + 024h]
add esp, 4
loc_67d93e:
mov ecx, dword ptr [edi + 028h]
push edi
push offset _ZN15CTaskSimpleJump18FinishAnimLaunchCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov edx, dword ptr [esi + 0558h]
pop edi
mov dword ptr [esi + 055Ch], edx
mov al, 1
pop esi
ret 4
db 090h
.text ends
end
