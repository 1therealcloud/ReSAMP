.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAnimManager__AddAnimation:near
extern CPedDamageResponseCalculator__dtor:near
extern _Z13FindPlayerPedi:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN12CEventDamage17ComputeDamageAnimEP4CPedb:near
extern _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN13CLocalisation15KickingWhenDownEv:near
extern _ZN13CLocalisation5BloodEv:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb:near
extern _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb:near
extern _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CEventDamage10AffectsPedEP4CPed:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK4CPed7IsAliveEv:near
extern _eh_handler_73a530:near
extern fZero:byte
extern sub_4b3a60:near
extern sub_4d6a70:near
public _ZN7CWeapon19GenerateDamageEventEP4CPedP7CEntity11eWeaponTypei14ePedPieceTypesi
public loc_73a639
public loc_73a641
public loc_73a673
public loc_73a6c3
public loc_73a6dd
public loc_73a724
public loc_73a751
public loc_73a756
public loc_73a78b
public loc_73a7b0
public loc_73a7e8
public loc_73a7ed
public loc_73a81e
public loc_73a828
public loc_73a82a
public loc_73a885
public loc_73a89a
.text segment byte public use32 'CODE'
_ZN7CWeapon19GenerateDamageEventEP4CPedP7CEntity11eWeaponTypei14ePedPieceTypesi:
push -1
push offset _eh_handler_73a530
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 05Ch
fild dword ptr [esp + 078h]
push ebx
mov ebx, dword ptr [esp + 078h]
push ebp
mov ebp, dword ptr [esp + 078h]
push esi
push edi
mov edi, dword ptr [esp + 08Ch]
push 0
push edi
push ebx
push ecx
fstp dword ptr [esp]
push ebp
lea ecx, [esp + 028h]
mov byte ptr [esp + 027h], 1
call near ptr _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb
mov esi, dword ptr [esp + 07Ch]
mov eax, dword ptr [esi + 046Ch]
mov ecx, dword ptr [esp + 090h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr eax, 8
and eax, 0FFFFFF01h
push eax
push 0
push ecx
push edi
push ebx
push edx
push ebp
lea ecx, [esp + 044h]
mov dword ptr [esp + 090h], 0
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
fld dword ptr [esi + 0540h]
fcomp dword ptr ds:[fZero]
mov byte ptr [esp + 074h], 1
fnstsw ax
test ah, 041h
jp near ptr loc_73a673
call near ptr _ZN13CLocalisation5BloodEv
test al, al
je near ptr loc_73a673
call near ptr _ZN13CLocalisation15KickingWhenDownEv
test al, al
je near ptr loc_73a673
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
je short loc_73a673
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0DAh
jne short loc_73a673
mov eax, dword ptr [esi + 018h]
push 0800h
push eax
call near ptr sub_4d6a70
add esp, 8
test eax, eax
push 041000000h
je short loc_73a639
mov ecx, dword ptr [esi + 018h]
push 027h
push 0
push ecx
jmp short loc_73a641
loc_73a639:
mov edx, dword ptr [esi + 018h]
push 024h
push 0
push edx
loc_73a641:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov esi, eax
add esp, 010h
test esi, esi
je near ptr loc_73a89a
push 0
mov ecx, esi
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
xor eax, eax
mov ax, word ptr [esi + 02Eh]
and eax, 0FFF7h
or eax, 1
mov word ptr [esi + 02Eh], ax
jmp near ptr loc_73a89a
loc_73a673:
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je near ptr loc_73a89a
push esi
lea ecx, [esp + 02Ch]
call near ptr _ZNK12CEventDamage10AffectsPedEP4CPed
test al, al
jne short loc_73a6c3
lea ecx, [esp + 028h]
mov byte ptr [esp + 074h], al
call near ptr _ZN12CEventDamageD2Ev
lea ecx, [esp + 014h]
mov dword ptr [esp + 074h], 0FFFFFFFFh
call near ptr CPedDamageResponseCalculator__dtor
pop edi
pop esi
pop ebp
xor al, al
pop ebx
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr fs:[0], ecx
add esp, 068h
ret
loc_73a6c3:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp ebp, eax
jne short loc_73a6dd
push ebp
push esi
push 2
call near ptr _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed
add esp, 0Ch
loc_73a6dd:
push 1
lea ecx, [esp + 064h]
push ecx
push esi
lea ecx, [esp + 020h]
call near ptr _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb
push 1
push ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax]
add esp, 8
test eax, eax
mov edi, 0100h
je short loc_73a724
cmp ebx, 036h
jne near ptr loc_73a7ed
test ebp, ebp
je near ptr loc_73a7ed
mov dl, byte ptr [ebp + 036h]
and dl, 7
cmp dl, 4
jne near ptr loc_73a7ed
loc_73a724:
test dword ptr [esi + 046Ch], edi
jne near ptr loc_73a7ed
fld dword ptr [esi + 0540h]
push 1
fcomp dword ptr ds:[fZero]
lea ecx, [esp + 02Ch]
push esi
fnstsw ax
test ah, 041h
jp short loc_73a751
call near ptr sub_4b3a60
jmp short loc_73a756
loc_73a751:
call near ptr _ZN12CEventDamage17ComputeDamageAnimEP4CPedb
loc_73a756:
mov eax, dword ptr [esp + 054h]
cmp eax, 01Ch
jl short loc_73a7b0
cmp eax, 01Fh
jg short loc_73a7b0
push eax
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_73a78b
mov ecx, dword ptr [esp + 054h]
mov edx, dword ptr [esp + 050h]
mov eax, dword ptr [esi + 018h]
push ecx
push edx
push eax
call near ptr CAnimManager__AddAnimation
add esp, 0Ch
loc_73a78b:
mov dword ptr [eax + 018h], 0
mov ecx, dword ptr [esp + 058h]
mov dword ptr [eax + 01Ch], ecx
mov edx, dword ptr [esp + 05Ch]
push 0
mov ecx, eax
mov dword ptr [eax + 024h], edx
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
or byte ptr [esp + 04Dh], 4
jmp short loc_73a7ed
loc_73a7b0:
cmp eax, 0BFh
je short loc_73a7ed
cmp eax, 0C0h
je short loc_73a7e8
mov ecx, dword ptr [esp + 058h]
mov edx, dword ptr [esp + 050h]
push ecx
push eax
mov eax, dword ptr [esi + 018h]
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov ecx, dword ptr [esp + 06Ch]
mov dword ptr [eax + 024h], ecx
mov al, byte ptr [esp + 05Dh]
add esp, 010h
or al, 4
mov byte ptr [esp + 04Dh], al
jmp short loc_73a7ed
loc_73a7e8:
mov byte ptr [esp + 013h], 0
loc_73a7ed:
xor bl, bl
test ebp, ebp
je short loc_73a82a
mov dl, byte ptr [ebp + 036h]
and dl, 7
cmp dl, 3
jne short loc_73a82a
mov ebp, dword ptr [ebp + 047Ch]
lea ecx, [ebp + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_73a81e
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0403h
je short loc_73a828
loc_73a81e:
cmp dword ptr [esp + 084h], 017h
jne short loc_73a82a
loc_73a828:
mov bl, 1
loc_73a82a:
mov al, byte ptr [esp + 04Dh]
shl bl, 4
xor bl, al
and bl, 010h
xor al, bl
mov byte ptr [esp + 04Dh], al
test dword ptr [esi + 046Ch], edi
je short loc_73a885
fld dword ptr [esi + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_73a885
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_73a885
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03FEh
je short loc_73a89a
loc_73a885:
mov esi, dword ptr [esi + 047Ch]
push 0
lea eax, [esp + 02Ch]
push eax
lea ecx, [esi + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
loc_73a89a:
lea ecx, [esp + 028h]
mov byte ptr [esp + 074h], 0
call near ptr _ZN12CEventDamageD2Ev
lea ecx, [esp + 014h]
mov dword ptr [esp + 074h], 0FFFFFFFFh
call near ptr CPedDamageResponseCalculator__dtor
mov ecx, dword ptr [esp + 06Ch]
mov al, byte ptr [esp + 013h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 068h
ret
.text ends
end
