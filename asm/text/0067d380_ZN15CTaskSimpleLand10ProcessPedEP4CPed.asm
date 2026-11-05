.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN15CTaskSimpleLand16FinishAnimLandCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN4CPad9GetSprintEv:near
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZNK4CPed8IsPlayerEv:near
extern fZero:byte
public _ZN15CTaskSimpleLand10ProcessPedEP4CPed
public loc_67d3c0
public loc_67d3e1
public loc_67d3ee
public loc_67d3f9
public loc_67d42f
public loc_67d475
public loc_67d4bc
public loc_67d4c3
public loc_67d505
public loc_67d529
public loc_67d53d
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleLand10ProcessPedEP4CPed:
sub esp, 0Ch
push esi
mov esi, ecx
mov al, byte ptr [esi + 010h]
test al, 1
push edi
je short loc_67d3f9
push ebx
mov ebx, dword ptr [esp + 01Ch]
and dword ptr [ebx + 046Ch], 0FFFFFBFFh
test byte ptr [esi + 010h], 2
jne short loc_67d3ee
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 1
mov dword ptr [esp + 014h], 2
xor edi, edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_67d3c0:
mov eax, dword ptr [esp + edi*4 + 0Ch]
mov ecx, dword ptr [ebx + 018h]
push eax
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov dword ptr [esi + 8], eax
je short loc_67d3e1
push 0
mov ecx, eax
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_67d3e1:
inc edi
cmp edi, 3
jl short loc_67d3c0
mov dword ptr [esi + 8], 0
loc_67d3ee:
pop ebx
pop edi
mov al, 1
pop esi
add esp, 0Ch
ret 4
loc_67d3f9:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
mov edi, dword ptr [esp + 018h]
jne short loc_67d42f
test al, 2
jne short loc_67d42f
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edi + 018h]
push 042C80000h
push edx
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN15CTaskSimpleLand16FinishAnimLandCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 8], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_67d42f:
test byte ptr [esi + 010h], 4
je near ptr loc_67d53d
mov ecx, dword ptr [edi + 014h]
cmp dword ptr [ecx + 028h], 03F800000h
jne short loc_67d475
fld dword ptr [edi + 050h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_67d475
fld dword ptr [edi + 054h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_67d475
fld dword ptr [edi + 058h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_67d4c3
loc_67d475:
test ecx, ecx
mov dword ptr [esp + 8], 0
mov eax, dword ptr [esp + 8]
lea edx, [edi + 050h]
mov dword ptr [edx], eax
mov dword ptr [esp + 0Ch], 0
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [edx + 4], eax
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [edi + 0558h]
mov dword ptr [esp + 018h], edx
je short loc_67d4bc
mov eax, edx
push eax
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_67d4c3
loc_67d4bc:
mov ecx, dword ptr [esp + 018h]
mov dword ptr [edi + 010h], ecx
loc_67d4c3:
mov edx, dword ptr [edi + 046Ch]
or edx, 0400h
mov ecx, edi
mov dword ptr [edi + 046Ch], edx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_67d529
mov ecx, edi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
cmp dword ptr [edi + 0534h], 7
jne short loc_67d505
mov ecx, eax
call near ptr _ZN4CPad9GetSprintEv
test al, al
je short loc_67d505
mov edx, dword ptr [esi + 8]
mov dword ptr [edx + 024h], 040000000h
loc_67d505:
cmp dword ptr [esi + 0Ch], 0Ah
je short loc_67d529
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax + 024h]
push 2
mov dword ptr [esp + 01Ch], ecx
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fmul dword ptr [esp + 01Ch]
mov edx, dword ptr [esi + 8]
add esp, 4
fstp dword ptr [edx + 024h]
loc_67d529:
mov dl, byte ptr [esi + 010h]
and dl, 0FBh
mov al, dl
test al, 2
mov byte ptr [esi + 010h], dl
je short loc_67d53d
or al, 1
mov byte ptr [esi + 010h], al
loc_67d53d:
pop edi
xor al, al
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
