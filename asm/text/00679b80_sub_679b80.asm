.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN13CLocalisation5BloodEv:near
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN8CShadows18AddPermanentShadowEhP9RwTextureP7CVectorffffshhhfjf:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZNK4CPed8IsPlayerEv:near
extern gpBloodPoolTex:byte
extern unk_85862c:byte
extern unk_858b1c:byte
extern unk_858cc4:byte
extern unk_86c338:byte
extern unk_86c33c:byte
extern unk_8703b0:byte
extern unk_8703b4:byte
extern unk_8703b8:byte
extern unk_8703bc:byte
extern unk_8703c0:byte
extern unk_96916c:byte
public sub_679b80
public loc_679bc1
public loc_679be8
public loc_679bec
public loc_679c07
public loc_679c11
public loc_679c3a
public loc_679c5c
public loc_679ca3
public loc_679cd0
public loc_679d02
public loc_679d13
public loc_679d16
public loc_679d54
public loc_679d63
public loc_679ff9
public loc_67a014
.text segment byte public use32 'CODE'
sub_679b80:
sub esp, 048h
mov eax, dword ptr ds:[unk_8703b0]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 058h]
push edi
mov edi, ecx
mov ecx, dword ptr [esi + 018h]
push 2
push ecx
mov dword ptr [esp + 018h], eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
xor ebx, ebx
add esp, 8
cmp eax, ebx
je short loc_679bc1
fld dword ptr ds:[unk_8703b8]
fsub dword ptr ds:[unk_8703b4]
fmul dword ptr [eax + 018h]
fadd dword ptr ds:[unk_8703b4]
jmp short loc_679be8
loc_679bc1:
mov edx, dword ptr [esi + 018h]
push 1
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
cmp eax, ebx
je short loc_679bec
fld dword ptr ds:[unk_8703b4]
fsub dword ptr ds:[unk_8703b0]
fmul dword ptr [eax + 018h]
fadd dword ptr ds:[unk_8703b0]
loc_679be8:
fstp dword ptr [esp + 010h]
loc_679bec:
mov eax, dword ptr ds:[unk_8703bc]
mov ecx, esi
mov dword ptr [esp + 05Ch], eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_679c07
mov al, byte ptr [edi + 025h]
test al, al
je short loc_679c11
loc_679c07:
mov ecx, dword ptr ds:[unk_8703c0]
mov dword ptr [esp + 05Ch], ecx
loc_679c11:
cmp dword ptr [esi + 0480h], ebx
je short loc_679c3a
push 2
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fmul dword ptr [esp + 014h]
push 2
fstp dword ptr [esp + 018h]
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fmul dword ptr [esp + 064h]
add esp, 8
fstp dword ptr [esp + 05Ch]
loc_679c3a:
mov al, byte ptr ds:[unk_96916c]
test al, al
je short loc_679c5c
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_679c5c
fld dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr [esp + 05Ch]
loc_679c5c:
mov edx, dword ptr [esp + 05Ch]
sub esp, 0Ch
mov dword ptr [esp + 040h], 0
mov ecx, dword ptr [esp + 040h]
mov dword ptr [esp + 048h], edx
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 048h]
mov dword ptr [esp + 044h], 0
mov edx, dword ptr [esp + 044h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
mov al, byte ptr [edi + 022h]
test al, al
je short loc_679ca3
mov dword ptr [esi + 044h], ebx
mov dword ptr [esi + 048h], ebx
jmp short loc_679d16
loc_679ca3:
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_679cd0
cmp dword ptr [esi + 0568h], ebx
je short loc_679d16
loc_679cd0:
cmp dword ptr [edi + 01Ch], ebx
jne short loc_679d16
fld dword ptr [esi + 0558h]
mov eax, dword ptr [esi + 0568h]
cmp eax, ebx
fsin
fmul dword ptr [esp + 010h]
je short loc_679d02
fsubr dword ptr [eax + 044h]
fstp dword ptr [esi + 044h]
fld dword ptr [esi + 0558h]
fcos
fmul dword ptr [esp + 010h]
fadd dword ptr [eax + 048h]
jmp short loc_679d13
loc_679d02:
fchs
fstp dword ptr [esi + 044h]
fld dword ptr [esi + 0558h]
fcos
fmul dword ptr [esp + 010h]
loc_679d13:
fstp dword ptr [esi + 048h]
loc_679d16:
mov edx, dword ptr [esi + 046Ch]
and edx, 0FFFFFFFEh
or edx, 0200h
mov dword ptr [esi + 046Ch], edx
cmp dword ptr [edi + 01Ch], ebx
jne short loc_679d63
mov al, byte ptr [edi + 022h]
test al, al
push 041000000h
je short loc_679d54
mov eax, dword ptr [esi + 018h]
push 080h
push ebx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
or byte ptr [eax + 02Eh], 8
jmp short loc_679d63
loc_679d54:
mov ecx, dword ptr [esi + 018h]
push 076h
push ebx
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_679d63:
test dword ptr [esi + 046Ch], 010000000h
je near ptr loc_67a014
call near ptr _ZN13CLocalisation5BloodEv
test al, al
je near ptr loc_67a014
mov edx, dword ptr [esi + 018h]
push edx
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ebp, eax
mov eax, dword ptr [esi + 04ACh]
mov ecx, dword ptr [eax + 014h]
push ecx
push ebp
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebp
mov edi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl edi, 6
add eax, edi
push eax
push 1
lea edx, [esp + 040h]
push edx
lea eax, [esp + 044h]
push eax
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
fld dword ptr [esp + 050h]
fsub dword ptr ds:[unk_858b1c]
mov eax, dword ptr [esi + 014h]
lea ecx, [eax + 010h]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 054h], edx
fld dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858cc4]
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 058h], edx
fst dword ptr [esp + 03Ch]
mov edx, dword ptr [eax]
fld dword ptr [esp + 058h]
mov dword ptr [esp + 05Ch], ecx
fmul dword ptr ds:[unk_858cc4]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 060h], edx
mov edx, dword ptr [eax + 8]
fst dword ptr [esp + 040h]
mov dword ptr [esp + 064h], ecx
fld dword ptr [esp + 05Ch]
push 03F800000h
fmul dword ptr ds:[unk_858cc4]
push 0BB8h
push 040800000h
push ebx
fst dword ptr [esp + 054h]
push ebx
fstp dword ptr [esp + 088h]
push 0FFh
fxch st(1)
push 0FFh
fadd dword ptr [esp + 064h]
mov dword ptr [esp + 084h], edx
fstp dword ptr [esp + 064h]
fadd dword ptr [esp + 068h]
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 090h]
fadd st(0), st(1)
fstp dword ptr [esp + 06Ch]
fstp st(0)
fld dword ptr [esp + 080h]
fmul dword ptr ds:[unk_86c33c]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 07Ch]
mov ebx, dword ptr [esp + 054h]
fmul dword ptr ds:[unk_86c33c]
push ebx
fstp dword ptr [esp + 09Ch]
fld dword ptr [esp + 078h]
mov eax, dword ptr [esp + 09Ch]
fmul dword ptr ds:[unk_86c338]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_86c338]
fstp dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 050h]
mov edx, dword ptr [esp + 054h]
push eax
push ecx
mov ecx, dword ptr ds:[gpBloodPoolTex]
push edx
lea eax, [esp + 074h]
push eax
push ecx
push 1
call near ptr _ZN8CShadows18AddPermanentShadowEhP9RwTextureP7CVectorffffshhhfjf
mov dword ptr [esp + 08Ch], 0
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [esp + 080h], edx
mov edx, dword ptr [esi + 018h]
add esp, 058h
mov dword ptr [esp + 038h], 0
mov eax, dword ptr [esp + 038h]
mov dword ptr [esp + 03Ch], 0
mov ecx, dword ptr [esp + 03Ch]
push edx
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 034h], ecx
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ebp, eax
mov eax, dword ptr [esi + 04B0h]
mov ecx, dword ptr [eax + 014h]
push ecx
push ebp
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebp
mov edi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl edi, 6
add eax, edi
push eax
push 1
lea edx, [esp + 040h]
push edx
lea eax, [esp + 044h]
push eax
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
fld dword ptr [esp + 050h]
fsub dword ptr ds:[unk_858b1c]
mov edx, dword ptr [esp + 07Ch]
fld dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 044h]
fld dword ptr [esp + 040h]
mov eax, dword ptr [esp + 030h]
push 03F800000h
fxch st(1)
fadd dword ptr [esp + 04Ch]
push 0BB8h
push 040800000h
push 0
push 0
fstp dword ptr [esp + 05Ch]
push 0FFh
fadd dword ptr [esp + 064h]
push 0FFh
push ebx
push edx
fstp dword ptr [esp + 070h]
push eax
mov eax, dword ptr ds:[gpBloodPoolTex]
mov dword ptr [esp + 09Ch], ecx
fld dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 05Ch]
fadd st(0), st(1)
push ecx
lea edx, [esp + 074h]
push edx
fstp dword ptr [esp + 080h]
push eax
push 1
fstp st(0)
call near ptr _ZN8CShadows18AddPermanentShadowEhP9RwTextureP7CVectorffffshhhfjf
mov eax, dword ptr [esi + 0750h]
add esp, 058h
cmp eax, 028h
jbe short loc_679ff9
add eax, -028h
mov dword ptr [esi + 0750h], eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 048h
ret 4
loc_679ff9:
mov eax, dword ptr [esi + 046Ch]
and eax, 0EFFFFFFFh
mov dword ptr [esi + 0750h], 0
mov dword ptr [esi + 046Ch], eax
loc_67a014:
pop edi
pop esi
pop ebp
pop ebx
add esp, 048h
ret 4
db 090h,090h
.text ends
end
