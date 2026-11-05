.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAnimManager__AddAnimation:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN4CPad18AimWeaponLeftRightEP4CPed:near
extern _ZN4CPad23ForceCameraBehindPlayerEv:near
extern _ZN4CPed18RestoreHeadingRateEv:near
extern _ZN4CPed20RestoreHeadingRateCBEP21CAnimBlendAssociationPv:near
extern _ZN6CStats22UpdateStatsWhenRunningEv:near
extern _ZN6CStats24UpdateStatsWhenSprintingEv:near
extern _ZN6CTimer13ms_fTimeScaleE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb:near
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern _ZNK16CPedIntelligence14GetTaskJetPackEv:near
extern _ZNK16CPedIntelligence15GetTaskFightingEv:near
extern fOne:byte
extern fZero:byte
extern sub_5a81b0:near
extern sub_600fb0:near
extern sub_60a820:near
extern unk_858b88:byte
extern unk_858c58:byte
extern unk_858c98:byte
extern unk_858ca0:byte
extern unk_858ee8:byte
extern unk_859060:byte
extern unk_859ef8:byte
extern unk_8d24ec:byte
extern unk_969177:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
public _ZN10CPlayerPed15SetRealMoveAnimEv
public loc_60aa80
public loc_60aa8d
public loc_60aaa2
public loc_60aaab
public loc_60aaaf
public loc_60aabe
public loc_60aac8
public loc_60ab03
public loc_60ab17
public loc_60ab2b
public loc_60ab3f
public loc_60ab51
public loc_60ab7a
public loc_60ab8d
public loc_60ac59
public loc_60ac73
public loc_60ac90
public loc_60acc8
public loc_60ace2
public loc_60acfd
public loc_60ad2e
public loc_60ad50
public loc_60add7
public loc_60adda
public loc_60ae4c
public loc_60ae6d
public loc_60aea0
public loc_60aeaf
public loc_60aede
public loc_60aee8
public loc_60aef9
public loc_60af06
public loc_60af1f
public loc_60af2f
public loc_60af45
public loc_60af5c
public loc_60af73
public loc_60af87
public loc_60af9b
public loc_60afc7
public loc_60afed
public loc_60b010
public loc_60b036
public loc_60b057
public loc_60b081
public loc_60b0a1
public loc_60b0ee
public loc_60b145
public loc_60b16b
public loc_60b1a3
public loc_60b1c5
public loc_60b1ee
public loc_60b210
public loc_60b25f
public loc_60b28f
public loc_60b2a6
public loc_60b2ca
public loc_60b2e8
public loc_60b2fa
public loc_60b324
public loc_60b330
public loc_60b374
public loc_60b395
public loc_60b399
public loc_60b3cf
public loc_60b3de
public loc_60b3e9
public loc_60b3f4
public loc_60b3fb
public loc_60b402
public loc_60b42c
public loc_60b44c
public loc_60b44f
.text segment byte public use32 'CODE'
_ZN10CPlayerPed15SetRealMoveAnimEv:
sub esp, 020h
push ebx
push ebp
push esi
push edi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
push 0
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, dword ptr [esi + 018h]
push 1
push ecx
mov dword ptr [esp + 024h], eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edx, dword ptr [esi + 018h]
push 2
push edx
mov ebp, eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esi + 018h]
push 5
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, dword ptr [esi + 018h]
push 3
push ecx
mov dword ptr [esp + 040h], eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edx, dword ptr [esi + 018h]
push 6
push edx
mov dword ptr [esp + 04Ch], eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edi, eax
mov eax, dword ptr [esi + 018h]
push 7
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, dword ptr [esi + 018h]
push 089h
push ecx
mov ebx, eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edx, dword ptr [esi + 018h]
add esp, 040h
push 08Ah
push edx
mov dword ptr [esp + 02Ch], eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esi + 018h]
push 0Ah
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov dword ptr [esp + 030h], eax
mov al, byte ptr [esi + 0470h]
add esp, 010h
test al, 1
je short loc_60aaab
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_60aa80
push 0
mov ecx, eax
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_60aa80:
test ebp, ebp
je short loc_60aa8d
push 0
mov ecx, ebp
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_60aa8d:
mov edx, dword ptr [esp + 010h]
test edx, edx
je short loc_60aaa2
push 0
mov ecx, edx
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
mov edx, dword ptr [esp + 010h]
loc_60aaa2:
and dword ptr [esi + 0470h], 0FFFFFFFEh
jmp short loc_60aaaf
loc_60aaab:
mov edx, dword ptr [esp + 010h]
loc_60aaaf:
test edi, edi
mov ecx, 03F800000h
je short loc_60aabe
test byte ptr [edi + 02Eh], 1
jne short loc_60aac8
loc_60aabe:
test ebx, ebx
je short loc_60ab03
test byte ptr [ebx + 02Eh], 1
je short loc_60ab03
loc_60aac8:
test edi, edi
mov dword ptr [esi + 0534h], 6
je near ptr loc_60b399
test byte ptr [edi + 02Eh], 1
jne near ptr loc_60b399
fld dword ptr [edi + 020h]
mov ecx, dword ptr [edi + 014h]
fld dword ptr [ecx + 010h]
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_60b399
or byte ptr [edi + 02Eh], 1
jmp near ptr loc_60b399
loc_60ab03:
test edi, edi
je short loc_60ab17
fld dword ptr [edi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
je short loc_60ab2b
loc_60ab17:
test ebx, ebx
je short loc_60ab8d
fld dword ptr [ebx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_60ab8d
loc_60ab2b:
test edi, edi
je short loc_60ab3f
or byte ptr [edi + 02Eh], 4
mov dword ptr [edi + 018h], ecx
mov dword ptr [edi + 01Ch], 0C1000000h
jmp short loc_60ab51
loc_60ab3f:
test ebx, ebx
je short loc_60ab51
or byte ptr [ebx + 02Eh], 4
mov dword ptr [ebx + 018h], ecx
mov dword ptr [ebx + 01Ch], 0C1000000h
loc_60ab51:
mov ecx, esi
call near ptr _ZN4CPed18RestoreHeadingRateEv
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jne short loc_60ab7a
mov edx, dword ptr [esi + 04D4h]
mov eax, dword ptr [esi + 018h]
push 041000000h
push 3
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_60ab7a:
mov dword ptr [eax + 018h], 0
mov dword ptr [eax + 01Ch], 041000000h
jmp near ptr loc_60b395
loc_60ab8d:
mov eax, dword ptr [esi + 0480h]
fld dword ptr [eax + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_60aeaf
test edx, edx
jne near ptr loc_60aeaf
mov ecx, esi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ecx, eax
call near ptr _ZN4CPad23ForceCameraBehindPlayerEv
test al, al
je near ptr loc_60ad2e
push 0
mov ecx, esi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ecx, eax
call near ptr _ZN4CPad18AimWeaponLeftRightEP4CPed
test ax, ax
je near ptr loc_60ad2e
movzx ecx, byte ptr ds:[unk_b6f081]
imul ecx, ecx, 0238h
cmp word ptr [ecx + unk_b6f1a8], 4
jne near ptr loc_60ad2e
push 0
mov ecx, esi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ecx, eax
call near ptr _ZN4CPad18AimWeaponLeftRightEP4CPed
movsx edx, ax
mov dword ptr [esp + 02Ch], edx
fild dword ptr [esp + 02Ch]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jp short loc_60ac90
mov edi, dword ptr [esp + 024h]
test edi, edi
je short loc_60ac59
fld dword ptr [edi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_60ac59
fld dword ptr [edi + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_60ac73
fld dword ptr [edi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_60ac73
loc_60ac59:
mov eax, dword ptr [esi + 018h]
push 041800000h
push 089h
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov edi, eax
loc_60ac73:
push 0
mov ecx, esi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ecx, eax
call near ptr _ZN4CPad18AimWeaponLeftRightEP4CPed
movsx ecx, ax
mov dword ptr [esp + 02Ch], ecx
fild dword ptr [esp + 02Ch]
jmp short loc_60acfd
loc_60ac90:
mov edi, dword ptr [esp + 028h]
test edi, edi
je short loc_60acc8
fld dword ptr [edi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_60acc8
fld dword ptr [edi + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_60ace2
fld dword ptr [edi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_60ace2
loc_60acc8:
mov edx, dword ptr [esi + 018h]
push 041800000h
push 08Ah
push 0
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov edi, eax
loc_60ace2:
push 0
mov ecx, esi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ecx, eax
call near ptr _ZN4CPad18AimWeaponLeftRightEP4CPed
movsx eax, ax
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
loc_60acfd:
mov ecx, dword ptr [esp + 01Ch]
fabs
test ecx, ecx
fmul dword ptr ds:[unk_8d24ec]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [edi + 024h]
je short loc_60ad50
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jp short loc_60ad50
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
jmp short loc_60ad50
loc_60ad2e:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jne short loc_60ad50
mov eax, dword ptr [esi + 04D4h]
mov ecx, dword ptr [esi + 018h]
push 040800000h
push 3
push eax
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_60ad50:
mov edx, dword ptr [esi + 0480h]
fld dword ptr [edx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_60ae6d
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence15GetTaskFightingEv
test eax, eax
jne near ptr loc_60ae6d
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
jne near ptr loc_60ae6d
mov ecx, dword ptr [esi + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
jne near ptr loc_60ae6d
mov ecx, dword ptr [esi + 047Ch]
call near ptr sub_600fb0
test eax, eax
jne near ptr loc_60ae6d
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence14GetTaskJetPackEv
test eax, eax
jne near ptr loc_60ae6d
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_60add7
add eax, 030h
jmp short loc_60adda
loc_60add7:
lea eax, [esi + 4]
loc_60adda:
mov edx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 0
push 1
push 0
push 03F000000h
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
jne short loc_60ae6d
mov eax, dword ptr [esp + 020h]
test eax, eax
jne near ptr loc_60aea0
call near ptr sub_5a81b0
cmp eax, 037h
push 040800000h
push 0Ah
jne short loc_60ae4c
mov ecx, dword ptr [esi + 018h]
push 04Ch
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
or byte ptr [eax + 02Eh], 1
mov dword ptr [esi + 0534h], 1
jmp near ptr loc_60b395
loc_60ae4c:
mov edx, dword ptr [esi + 018h]
push 0
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
or byte ptr [eax + 02Eh], 1
mov dword ptr [esi + 0534h], 1
jmp near ptr loc_60b395
loc_60ae6d:
mov ecx, dword ptr [esp + 020h]
test ecx, ecx
je short loc_60aea0
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_60aea0
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_60aea0
and byte ptr [ecx + 02Eh], 0FEh
mov dword ptr [ecx + 01Ch], 0C0000000h
loc_60aea0:
mov dword ptr [esi + 0534h], 1
jmp near ptr loc_60b395
loc_60aeaf:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
je near ptr loc_60af45
mov eax, dword ptr [esp + 018h]
test eax, eax
jne short loc_60aede
mov eax, dword ptr [esi + 04D4h]
mov ecx, dword ptr [esi + 018h]
push 5
push eax
push ecx
call near ptr CAnimManager__AddAnimation
add esp, 0Ch
mov dword ptr [esp + 018h], eax
jmp short loc_60aee8
loc_60aede:
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], 0
loc_60aee8:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_60aef9
push 0
mov ecx, eax
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_60aef9:
test ebp, ebp
je short loc_60af06
push 0
mov ecx, ebp
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_60af06:
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
mov eax, dword ptr [esp + 020h]
test eax, eax
je short loc_60af1f
mov dword ptr [eax + 01Ch], 0C0800000h
loc_60af1f:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_60af2f
mov ecx, eax
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_60af2f:
mov dword ptr [esp + 010h], 0
mov edx, dword ptr [esp + 010h]
mov dword ptr [esi + 0534h], 4
loc_60af45:
test edi, edi
je short loc_60af5c
mov eax, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [eax]
mov ecx, esi
call near ptr _ZN4CPed18RestoreHeadingRateEv
mov edx, dword ptr [esp + 010h]
loc_60af5c:
test ebx, ebx
je short loc_60af73
mov edx, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [edx]
mov ecx, esi
call near ptr _ZN4CPed18RestoreHeadingRateEv
mov edx, dword ptr [esp + 010h]
loc_60af73:
mov eax, dword ptr [esp + 024h]
test eax, eax
je short loc_60af87
mov ecx, eax
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov edx, dword ptr [esp + 010h]
loc_60af87:
mov eax, dword ptr [esp + 028h]
test eax, eax
je short loc_60af9b
mov ecx, eax
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
mov edx, dword ptr [esp + 010h]
loc_60af9b:
mov eax, dword ptr [esp + 014h]
test eax, eax
jne short loc_60afc7
mov eax, dword ptr [esi + 04D4h]
mov ecx, dword ptr [esi + 018h]
push 0
push eax
push ecx
call near ptr CAnimManager__AddAnimation
mov edx, dword ptr [esp + 01Ch]
add esp, 0Ch
mov dword ptr [esp + 014h], eax
mov dword ptr [eax + 018h], 0
loc_60afc7:
test ebp, ebp
jne short loc_60afed
mov edx, dword ptr [esi + 04D4h]
mov eax, dword ptr [esi + 018h]
push 1
push edx
push eax
call near ptr CAnimManager__AddAnimation
mov edx, dword ptr [esp + 01Ch]
mov ebp, eax
add esp, 0Ch
mov dword ptr [ebp + 018h], 0
loc_60afed:
mov eax, dword ptr [esp + 018h]
test eax, eax
je short loc_60b036
test byte ptr [eax + 02Eh], 1
je short loc_60b010
fld dword ptr [eax + 028h]
mov ecx, dword ptr [eax + 014h]
fadd dword ptr [eax + 020h]
fld dword ptr [ecx + 010h]
fcompp
fnstsw ax
test ah, 041h
jp short loc_60b036
loc_60b010:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [ecx]
mov edi, 1
push edi
call dword ptr [edx]
mov eax, dword ptr [esp + 014h]
or word ptr [eax + 02Eh], di
or word ptr [ebp + 02Eh], di
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 018h], 0
loc_60b036:
mov eax, dword ptr [esi + 0534h]
mov ecx, 7
xor edi, edi
cmp eax, ecx
jne short loc_60b057
cmp dword ptr [esp + 018h], edi
je short loc_60b057
mov dword ptr [esi + 0534h], 1
loc_60b057:
cmp edx, edi
je near ptr loc_60b1ee
cmp dword ptr [esi + 0534h], ecx
jne short loc_60b081
mov eax, dword ptr [esi + 0480h]
fld dword ptr [eax + 014h]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 5
jp near ptr loc_60b1ee
loc_60b081:
fld dword ptr [edx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_60b0a1
or byte ptr [edx + 02Eh], 4
mov dword ptr [edx + 01Ch], 0C47A0000h
jmp near ptr loc_60b1c5
loc_60b0a1:
fld dword ptr [edx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_60b0ee
fld dword ptr [edx + 018h]
fcomp dword ptr ds:[unk_858c98]
fnstsw ax
test ah, 5
jp short loc_60b0ee
mov ecx, dword ptr [esi + 0480h]
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_60b1c5
mov dword ptr [edx + 01Ch], 0C1000000h
mov dword ptr [ebp + 01Ch], 041000000h
jmp near ptr loc_60b1c5
loc_60b0ee:
mov eax, dword ptr [esi + 0480h]
fld dword ptr [eax + 014h]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 5
jp near ptr loc_60b1a3
fld dword ptr [edx + 020h]
mov ecx, dword ptr [edx + 014h]
fdiv dword ptr [ecx + 010h]
fcomp qword ptr ds:[unk_859060]
fnstsw ax
test ah, 5
jp short loc_60b145
mov edx, dword ptr [esi + 018h]
push 6
xor edi, edi
push edi
push edx
call near ptr CAnimManager__AddAnimation
add esp, 0Ch
push esi
push offset _ZN4CPed20RestoreHeadingRateCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [eax + 018h], 03F800000h
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
jmp short loc_60b16b
loc_60b145:
mov eax, dword ptr [esi + 018h]
push 7
push 0
push eax
call near ptr CAnimManager__AddAnimation
add esp, 0Ch
push esi
push offset _ZN4CPed20RestoreHeadingRateCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [eax + 018h], 03F800000h
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
xor edi, edi
loc_60b16b:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esi + 0560h], edi
or byte ptr [eax + 02Eh], 4
mov dword ptr [eax + 01Ch], 0C47A0000h
mov eax, dword ptr [esp + 014h]
mov ecx, 0FFFEh
and word ptr [eax + 02Eh], cx
and word ptr [ebp + 02Eh], cx
mov dword ptr [eax + 018h], edi
mov dword ptr [ebp + 018h], edi
mov dword ptr [eax + 01Ch], edi
mov dword ptr [ebp + 01Ch], edi
jmp short loc_60b1c5
loc_60b1a3:
fld dword ptr [edx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_60b1c5
or byte ptr [edx + 02Eh], 4
mov dword ptr [edx + 01Ch], 0BF800000h
mov dword ptr [ebp + 01Ch], 03F800000h
loc_60b1c5:
mov ecx, dword ptr [esi + 0480h]
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne near ptr loc_60b324
mov dword ptr [esi + 0534h], 6
jmp near ptr loc_60b399
loc_60b1ee:
cmp dword ptr [esp + 018h], edi
je short loc_60b210
mov eax, dword ptr [esp + 014h]
mov ecx, 0FFFEh
and word ptr [eax + 02Eh], cx
and word ptr [ebp + 02Eh], cx
mov dword ptr [eax + 018h], edi
mov dword ptr [ebp + 018h], edi
jmp near ptr loc_60b399
loc_60b210:
cmp dword ptr [esi + 0534h], ecx
jne near ptr loc_60b2fa
cmp edx, edi
jne near ptr loc_60b2ca
fld dword ptr [ebp + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_60b2a6
mov ecx, dword ptr [esp + 014h]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_60b25f
fld dword ptr [ebp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_60b25f
mov dword ptr [ecx + 018h], 03F800000h
loc_60b25f:
fld dword ptr [ebp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_60b28f
mov edx, dword ptr [esi + 04D4h]
mov eax, dword ptr [esi + 018h]
push 040800000h
push 1
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov edx, dword ptr [esp + 020h]
add esp, 010h
mov ebp, eax
loc_60b28f:
fld dword ptr [ebp + 01Ch]
mov ecx, dword ptr [esi + 0480h]
fadd dword ptr ds:[fOne]
fstp dword ptr [ecx + 014h]
jmp near ptr loc_60b399
loc_60b2a6:
mov edx, dword ptr [esi + 04D4h]
mov eax, dword ptr [esi + 018h]
push 040000000h
push 2
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov dword ptr [esp + 010h], eax
mov edx, eax
xor edi, edi
jmp short loc_60b2e8
loc_60b2ca:
fld dword ptr [edx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_60b2e8
mov dword ptr [edx + 01Ch], 040000000h
mov dword ptr [ebp + 01Ch], 0C0000000h
loc_60b2e8:
cmp edx, edi
je near ptr loc_60b399
call near ptr _ZN6CStats24UpdateStatsWhenSprintingEv
jmp near ptr loc_60b395
loc_60b2fa:
mov ecx, dword ptr [esi + 0480h]
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_60b330
mov eax, dword ptr [esp + 014h]
mov dword ptr [eax + 018h], 03F800000h
mov dword ptr [ebp + 018h], edi
mov dword ptr [eax + 01Ch], edi
mov dword ptr [ebp + 01Ch], edi
loc_60b324:
mov dword ptr [esi + 0534h], 4
jmp short loc_60b399
loc_60b330:
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
mov eax, dword ptr [esp + 014h]
jp short loc_60b374
fld dword ptr ds:[unk_858ca0]
fsub dword ptr [ecx + 014h]
fstp dword ptr [eax + 018h]
mov ecx, dword ptr [esi + 0480h]
fld dword ptr [ecx + 014h]
fsub dword ptr ds:[fOne]
fstp dword ptr [ebp + 018h]
mov dword ptr [eax + 01Ch], edi
mov dword ptr [ebp + 01Ch], edi
mov dword ptr [esi + 0534h], 6
jmp short loc_60b399
loc_60b374:
xor ecx, ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [ebp + 018h], 03F800000h
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [ebp + 01Ch], ecx
mov dword ptr [esi + 0534h], 6
call near ptr _ZN6CStats22UpdateStatsWhenRunningEv
loc_60b395:
mov edx, dword ptr [esp + 010h]
loc_60b399:
mov eax, dword ptr [esi + 0480h]
test byte ptr [eax + 034h], 2
je short loc_60b402
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr [eax + 03Ch]
jbe short loc_60b3cf
mov cl, byte ptr ds:[unk_969177]
test cl, cl
jne short loc_60b3cf
and dword ptr [eax + 034h], 0FFFFFFFDh
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], 03F800000h
mov ecx, 03F800000h
jmp short loc_60b3de
loc_60b3cf:
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], 03EAAAAABh
mov ecx, 040000000h
loc_60b3de:
mov eax, dword ptr [esp + 018h]
test eax, eax
je short loc_60b3e9
mov dword ptr [eax + 024h], ecx
loc_60b3e9:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_60b3f4
mov dword ptr [eax + 024h], ecx
loc_60b3f4:
test ebp, ebp
je short loc_60b3fb
mov dword ptr [ebp + 024h], ecx
loc_60b3fb:
test edx, edx
je short loc_60b44f
mov dword ptr [edx + 024h], ecx
loc_60b402:
test edx, edx
je short loc_60b44f
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 0Fh
jne short loc_60b42c
mov dword ptr [edx + 024h], 03F333333h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_60b42c:
push 0
mov ecx, esi
call near ptr sub_60a820
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_60b44c
fstp st(0)
fld dword ptr ds:[fOne]
loc_60b44c:
fstp dword ptr [edx + 024h]
loc_60b44f:
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
