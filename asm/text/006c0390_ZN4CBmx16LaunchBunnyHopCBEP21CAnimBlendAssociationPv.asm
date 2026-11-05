.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern fOne:byte
extern fZero:byte
extern unk_858c80:byte
extern unk_871514:byte
extern unk_87151c:byte
extern unk_871520:byte
extern unk_969161:byte
public _ZN4CBmx16LaunchBunnyHopCBEP21CAnimBlendAssociationPv
public loc_6c03c2
public loc_6c03ec
public loc_6c040f
public loc_6c0432
public loc_6c0449
public loc_6c04fb
.text segment byte public use32 'CODE'
_ZN4CBmx16LaunchBunnyHopCBEP21CAnimBlendAssociationPv:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 018h]
fld dword ptr [esi + 0730h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6c03c2
fld dword ptr [esi + 0734h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6c04fb
loc_6c03c2:
fld dword ptr [esi + 0738h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6c03ec
fld dword ptr [esi + 073Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6c04fb
loc_6c03ec:
fld dword ptr [esi + 0814h]
fdiv dword ptr ds:[unk_871514]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6c040f
fstp st(0)
fld dword ptr ds:[fOne]
loc_6c040f:
fadd dword ptr ds:[fOne]
mov al, byte ptr [esi + 036h]
test al, 0F8h
fstp dword ptr [esp + 018h]
jne short loc_6c0432
push 6
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fmul dword ptr [esp + 01Ch]
add esp, 4
fstp dword ptr [esp + 018h]
loc_6c0432:
mov al, byte ptr ds:[unk_969161]
test al, al
je short loc_6c0449
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 018h]
loc_6c0449:
fld dword ptr ds:[unk_87151c]
mov eax, dword ptr [esi + 014h]
fmul dword ptr [esi + 08Ch]
add eax, 020h
sub esp, 0Ch
fmul dword ptr [esp + 024h]
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
fld st(0)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
fmul dword ptr [eax + 8]
mov eax, esp
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
fld dword ptr ds:[unk_871520]
fmul dword ptr [esi + 090h]
mov eax, dword ptr [esi + 014h]
add eax, 010h
sub esp, 0Ch
fmul dword ptr [esp + 024h]
mov edx, esp
sub esp, 0Ch
fld st(0)
fmul dword ptr [eax + 010h]
fstp dword ptr [esp + 01Ch]
fld st(0)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 020h]
fmul dword ptr [eax + 018h]
mov ecx, dword ptr [eax]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 020h]
mov ecx, esp
mov dword ptr [ecx], edx
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6c04fb:
pop esi
add esp, 0Ch
ret
.text ends
end
