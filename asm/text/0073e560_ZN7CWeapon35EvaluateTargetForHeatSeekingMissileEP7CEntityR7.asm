.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision10DistToLineEPK7CVectorS2_S2_:near
extern fMinusOne:byte
extern unk_858b1c:byte
extern unk_858c84:byte
extern unk_859f80:byte
public _ZN7CWeapon35EvaluateTargetForHeatSeekingMissileEP7CEntityR7CVectorS3_fbS1_
public loc_73e575
public loc_73e5eb
public loc_73e662
public loc_73e668
public loc_73e67f
public loc_73e687
.text segment byte public use32 'CODE'
_ZN7CWeapon35EvaluateTargetForHeatSeekingMissileEP7CEntityR7CVectorS3_fbS1_:
sub esp, 018h
push esi
mov esi, dword ptr [esp + 020h]
mov edx, dword ptr [esi + 014h]
test edx, edx
lea ecx, [edx + 030h]
jne short loc_73e575
lea ecx, [esi + 4]
loc_73e575:
test edx, edx
fld dword ptr [ecx]
mov eax, dword ptr [esp + 024h]
fsub dword ptr [eax]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 028h]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fstp dword ptr [esp + 020h]
fld dword ptr [ecx]
fmul dword ptr ds:[unk_859f80]
fld dword ptr [ecx + 4]
fmul dword ptr ds:[unk_859f80]
fld dword ptr [ecx + 8]
lea ecx, [edx + 030h]
fmul dword ptr ds:[unk_859f80]
fstp dword ptr [esp + 0Ch]
fxch st(1)
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 0Ch]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
jne short loc_73e5eb
lea ecx, [esi + 4]
loc_73e5eb:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 4], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 8], edx
mov ecx, dword ptr [ecx + 8]
lea edx, [esp + 4]
mov dword ptr [esp + 0Ch], ecx
push edx
lea ecx, [esp + 014h]
push ecx
push eax
call near ptr _ZN10CCollision10DistToLineEPK7CVectorS2_S2_
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 02Ch]
add esp, 0Ch
fsqrt
fmul dword ptr ds:[unk_858b1c]
fld dword ptr [esp + 024h]
fdiv dword ptr [esp + 020h]
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_73e67f
mov al, byte ptr [esp + 030h]
test al, al
je short loc_73e668
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 2
jne short loc_73e668
mov eax, dword ptr [esi + 0594h]
cmp eax, 3
je short loc_73e662
cmp eax, 4
jne short loc_73e668
loc_73e662:
fmul dword ptr ds:[unk_858c84]
loc_73e668:
mov eax, dword ptr [esp + 034h]
test eax, eax
je short loc_73e687
cmp eax, esi
jne short loc_73e687
fmul dword ptr ds:[unk_858c84]
pop esi
add esp, 018h
ret
loc_73e67f:
fstp st(0)
fld dword ptr ds:[fMinusOne]
loc_73e687:
pop esi
add esp, 018h
ret
db 090h,090h,090h,090h
.text ends
end
