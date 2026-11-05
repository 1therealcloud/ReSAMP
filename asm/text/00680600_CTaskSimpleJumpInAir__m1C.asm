.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Scale_0:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN16CTaskSimpleInAir17DeleteInAirAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZNK4CPed8IsPlayerEv:near
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern gravity:byte
extern sub_4abba0:near
extern sub_6803a0:near
extern unk_858b38:byte
extern unk_858b40:byte
extern unk_858b90:byte
extern unk_858c4c:byte
extern unk_858ef4:byte
extern unk_858fdc:byte
extern unk_859918:byte
extern unk_859948:byte
extern unk_8703a4:byte
extern unk_8703a8:byte
extern unk_8703ac:byte
extern unk_8703b0:byte
extern unk_870644:byte
extern unk_8d2ef8:byte
extern unk_8d2efc:byte
public CTaskSimpleJumpInAir__m1C
public loc_680656
public loc_6806ad
public loc_6806b2
public loc_6806bb
public loc_680702
public loc_680731
public loc_680748
public loc_68079b
public loc_6807b6
public loc_6807dd
public loc_6807f2
public loc_6807f5
public loc_680807
public loc_680851
public loc_68087d
public loc_6808bd
public loc_6808da
public loc_6809af
public loc_6809c2
public loc_6809f9
public loc_680a44
public loc_680a7a
public loc_680b2c
public loc_680b65
public loc_680b6c
public loc_680be8
public loc_680c00
public loc_680c0c
public loc_680c3c
.text segment byte public use32 'CODE'
CTaskSimpleJumpInAir__m1C:
sub esp, 04Ch
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 060h]
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 038h]
mov esi, ecx
fld dword ptr [eax + 034h]
mov ecx, dword ptr [eax + 030h]
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 018h], ecx
mov ebp, 027h
fstp dword ptr [esp + 020h]
fld dword ptr [eax + 038h]
mov al, byte ptr [esi + 034h]
test al, al
fsub dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 02Ch]
je short loc_6806bb
test al, al
je short loc_6806bb
mov al, byte ptr [esi + 035h]
test al, al
je short loc_680656
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 02Ch], edx
mov byte ptr [esi + 035h], 0
loc_680656:
mov eax, dword ptr [esi + 030h]
mov ecx, dword ptr [esi + 02Ch]
mov ebx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, ecx
cmp ebx, eax
sbb al, al
inc al
test al, al
je short loc_6806bb
cmp dword ptr [edi + 0530h], ebp
je short loc_6806bb
fld dword ptr [edi + 04Ch]
fmul dword ptr ds:[unk_858b40]
fcomp dword ptr ds:[unk_870644]
fnstsw ax
test ah, 041h
jp short loc_6806bb
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
push 0
push 0
push 0
push 03F800000h
mov ecx, edi
push 0
je short loc_6806ad
push 0166h
jmp short loc_6806b2
loc_6806ad:
push 015Ah
loc_6806b2:
call near ptr _ZN4CPed3SayEtjfhhh
mov byte ptr [esi + 034h], 0
loc_6806bb:
mov eax, dword ptr [esi + 01Ch]
test eax, eax
mov bl, 2
jne near ptr loc_680807
or dword ptr [edi + 046Ch], 0200h
mov al, byte ptr [esi + 024h]
test al, 1
je short loc_680748
mov ecx, dword ptr [edi + 018h]
push 076h
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov dword ptr [esi + 01Ch], eax
jne short loc_680702
mov edx, dword ptr [edi + 018h]
push 080h
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov dword ptr [esi + 01Ch], eax
loc_680702:
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
je short loc_680731
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6807f5
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp near ptr loc_6807f5
loc_680731:
mov eax, dword ptr [edi + 018h]
push 040800000h
push 076h
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
jmp near ptr loc_6807f2
loc_680748:
db 084h,0C3h ; test bl, al
je short loc_68079b
fld dword ptr [edi + 04Ch]
fcomp dword ptr ds:[unk_8703a8]
fnstsw ax
test ah, 041h
jp near ptr loc_6807f5
mov ecx, dword ptr [edi + 018h]
push 040800000h
push 079h
push 0
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN16CTaskSimpleInAir17DeleteInAirAnimCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 01Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov edx, dword ptr [esi + 01Ch]
mov dword ptr [edx + 01Ch], 03F000000h
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [eax + 018h], 03F800000h
jmp short loc_6807f5
loc_68079b:
mov eax, dword ptr [esi + 01Ch]
test eax, eax
jne short loc_6807b6
mov ecx, dword ptr [edi + 018h]
push 080h
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov dword ptr [esi + 01Ch], eax
loc_6807b6:
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
je short loc_6807dd
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6807f5
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6807f5
loc_6807dd:
mov edx, dword ptr [edi + 018h]
push 040800000h
push 079h
push 0
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov dword ptr [esi + 01Ch], eax
loc_6807f2:
add esp, 010h
loc_6807f5:
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
je short loc_680807
push esi
push offset _ZN16CTaskSimpleInAir17DeleteInAirAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_680807:
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
je short loc_68087d
cmp word ptr [ecx + 02Ch], 080h
jne short loc_68087d
test byte ptr [edi + 046Ch], 1
jne short loc_68087d
fld dword ptr [ecx + 020h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 010h]
fcompp
fnstsw ax
test ah, 041h
jne short loc_68087d
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
je short loc_680851
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_68087d
loc_680851:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
fmul dword ptr [edi + 08Ch]
mov ecx, edi
fmul dword ptr ds:[unk_8703ac]
fmul dword ptr ds:[gravity]
fstp dword ptr [esp]
push 0
push 0
call near ptr sub_4abba0
jmp near ptr loc_680a7a
loc_68087d:
fld dword ptr [edi + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_6808bd
fld dword ptr [edi + 044h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6808da
fld dword ptr [edi + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6808da
fld dword ptr [edi + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6808da
loc_6808bd:
test byte ptr [esi + 024h], bl
jne near ptr loc_6809af
mov eax, dword ptr [edi + 0530h]
cmp eax, 036h
je short loc_6808da
cmp eax, 037h
jne near ptr loc_6809af
loc_6808da:
test byte ptr [esi + 024h], bl
jne near ptr loc_680a7a
mov eax, dword ptr [esi + 4]
test eax, eax
je near ptr loc_680a7a
mov eax, dword ptr [eax + 4]
test eax, eax
je near ptr loc_680a7a
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0D3h
jne near ptr loc_680a7a
mov ecx, dword ptr [edi + 014h]
fld dword ptr [edi + 04Ch]
fmul dword ptr [ecx + 018h]
add ecx, 010h
fld dword ptr [edi + 048h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [edi + 044h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fld dword ptr ds:[unk_8703b0]
fmul dword ptr ds:[unk_8703a4]
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 060h]
fnstsw ax
test ah, 5
jp near ptr loc_680a7a
cmp dword ptr [esi + 028h], 03E8h
jge near ptr loc_680a7a
fld dword ptr [esp + 060h]
push ecx
fsub dword ptr [esp + 014h]
lea eax, [esp + 028h]
fmul dword ptr [edi + 08Ch]
fstp dword ptr [esp]
push ecx
push eax
call near ptr CVector__Scale_0
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add dword ptr [esi + 028h], eax
jmp near ptr loc_680a7a
loc_6809af:
fld dword ptr [edi + 04Ch]
fcomp dword ptr [esi + 020h]
fnstsw ax
test ah, 5
jp short loc_6809c2
mov ecx, dword ptr [edi + 04Ch]
mov dword ptr [esi + 020h], ecx
loc_6809c2:
mov cl, byte ptr [edi + 046Ch]
and cl, 1
jne short loc_6809f9
mov ecx, dword ptr [esp + 02Ch]
push 0
push 0
push 0
push 1
push 0
push 1
push 1
lea edx, [esp + 030h]
push edx
lea eax, [esp + 050h]
push eax
push ecx
lea edx, [esp + 040h]
push edx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
mov cl, al
loc_6809f9:
test byte ptr [esi + 024h], bl
je near ptr loc_680b6c
fld dword ptr [edi + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp near ptr loc_680b65
fld dword ptr [edi + 04Ch]
fcomp dword ptr ds:[unk_8d2efc]
fnstsw ax
test ah, 041h
jne near ptr loc_680b65
mov eax, dword ptr [esi + 028h]
inc eax
mov dword ptr [esi + 028h], eax
cmp eax, dword ptr ds:[unk_8d2ef8]
jle near ptr loc_680b6c
or dword ptr [edi + 046Ch], 1
loc_680a44:
mov ecx, dword ptr [edi + 014h]
fld dword ptr [ecx + 038h]
fsub dword ptr [esp + 038h]
fcomp dword ptr ds:[unk_859918]
fnstsw ax
test ah, 5
jnp near ptr loc_680c0c
test byte ptr [edi + 046Ch], 1
jne near ptr loc_680c0c
mov eax, dword ptr [edi + 0FCh]
test eax, eax
jne near ptr loc_680c0c
loc_680a7a:
test byte ptr [esi + 024h], 1
je near ptr loc_680c00
mov ecx, dword ptr [esi + 038h]
test ecx, ecx
lea eax, [esi + 038h]
mov dword ptr [esp + 060h], eax
jne near ptr loc_680c00
mov eax, dword ptr [edi + 0530h]
cmp eax, 036h
je near ptr loc_680c00
cmp eax, 037h
je near ptr loc_680c00
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_680c00
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne near ptr loc_680c00
fld dword ptr [edi + 04Ch]
fcomp dword ptr ds:[unk_858fdc]
fnstsw ax
test ah, 041h
jne near ptr loc_680c00
fld dword ptr [edi + 048h]
fld dword ptr [edi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
jne near ptr loc_680c00
mov ecx, dword ptr [esi + 4]
xor ebx, ebx
test ecx, ecx
je short loc_680b2c
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0F0h
jne short loc_680b2c
mov ebx, dword ptr [esi + 4]
test ebx, ebx
je short loc_680b2c
mov al, byte ptr [ebx + 0Eh]
test al, al
jne near ptr loc_680c00
loc_680b2c:
push 0
lea eax, [esi + 018h]
push eax
lea ebp, [esi + 014h]
push ebp
add esi, 8
push esi
push edi
call near ptr sub_6803a0
mov ecx, dword ptr [esp + 074h]
add esp, 014h
test eax, eax
mov dword ptr [ecx], eax
je near ptr loc_680be8
push ecx
mov ecx, eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 04Ch
ret 4
loc_680b65:
mov dword ptr [esi + 028h], 0
loc_680b6c:
test cl, cl
jne near ptr loc_680a44
cmp dword ptr [edi + 0530h], ebp
je near ptr loc_680a7a
fld dword ptr [edi + 04Ch]
fcomp dword ptr ds:[unk_858ef4]
fnstsw ax
test ah, 5
jp near ptr loc_680a7a
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
je near ptr loc_680a7a
cmp word ptr [ecx + 02Ch], 078h
je near ptr loc_680a7a
test ecx, ecx
je near ptr loc_680a7a
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov eax, dword ptr [edi + 018h]
push 040800000h
push 078h
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN16CTaskSimpleInAir17DeleteInAirAnimCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 01Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
jmp near ptr loc_680a7a
loc_680be8:
fld dword ptr [ebp]
fcomp dword ptr ds:[unk_859948]
fnstsw ax
test ah, 5
jp short loc_680c00
test ebx, ebx
je short loc_680c00
mov byte ptr [ebx + 0Eh], 1
loc_680c00:
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 04Ch
ret 4
loc_680c0c:
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_680c3c
test byte ptr [esi + 024h], bl
je short loc_680c3c
mov dword ptr [eax + 01Ch], 0C47A0000h
mov eax, dword ptr [esi + 01Ch]
or byte ptr [eax + 02Eh], 4
mov ecx, dword ptr [esi + 01Ch]
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 01Ch], 0
loc_680c3c:
and dword ptr [edi + 046Ch], 0FFFFFDFFh
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 04Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
