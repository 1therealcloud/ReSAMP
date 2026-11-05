.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN7CDarkel30ThisPedShouldBeKilledForFrenzyEPK4CPed:near
extern _ZN7CDarkel34ThisVehicleShouldBeKilledForFrenzyEPK8CVehicle:near
extern _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb:near
extern fOne:byte
extern unk_858b8c:byte
extern unk_863e0c:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN7CWeapon38FindNearestTargetEntityWithScreenCoorsEfff7CVectorPfS1_
public loc_73e2b0
public loc_73e309
public loc_73e30c
public loc_73e36b
public loc_73e36e
public loc_73e3ef
public loc_73e3f1
public loc_73e3f9
public loc_73e412
public loc_73e464
public loc_73e467
public loc_73e4c6
public loc_73e4c9
public loc_73e54a
public loc_73e54c
public loc_73e554
.text segment byte public use32 'CODE'
_ZN7CWeapon38FindNearestTargetEntityWithScreenCoorsEfff7CVectorPfS1_:
sub esp, 01Ch
fild dword ptr ds:[unk_c17044]
push ebx
fld dword ptr ds:[unk_863e0c]
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push ebp
fmul st(0), st(1)
push esi
push edi
mov edi, dword ptr [ebx + 8]
test edi, edi
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 030h]
mov dword ptr [esp + 014h], 0
fadd dword ptr ds:[fOne]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 030h]
fstp st(0)
fld dword ptr [esp + 034h]
fadd dword ptr ds:[fOne]
fimul dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 034h]
je near ptr loc_73e3f9
mov ebp, edi
imul ebp, ebp, 07C4h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_73e2b0:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 07C4h
test cl, cl
js near ptr loc_73e3f1
mov esi, dword ptr [ebx]
add esi, ebp
je near ptr loc_73e3f1
cmp dword ptr [esi + 0530h], 037h
je near ptr loc_73e3f1
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne near ptr loc_73e3f1
push esi
call near ptr _ZN7CDarkel30ThisPedShouldBeKilledForFrenzyEPK4CPed
add esp, 4
test al, al
je near ptr loc_73e3f1
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_73e309
add eax, 030h
jmp short loc_73e30c
loc_73e309:
lea eax, [esi + 4]
loc_73e30c:
push 1
push 1
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea ecx, [esp + 030h]
push ecx
push eax
call near ptr _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb
add esp, 018h
test al, al
je near ptr loc_73e3f1
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 030h]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 034h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_73e3ef
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_73e36b
add eax, 030h
jmp short loc_73e36e
loc_73e36b:
lea eax, [esi + 4]
loc_73e36e:
fld dword ptr [eax]
fsub dword ptr [esp + 03Ch]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 040h]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 038h]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_73e3ef
mov eax, dword ptr [esp + 048h]
fstp dword ptr [esp + 010h]
test eax, eax
mov dword ptr [esp + 014h], esi
je short loc_73e3f1
fild dword ptr ds:[unk_c17044]
mov edx, dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858b8c]
fdivr dword ptr [esp + 020h]
fsub dword ptr ds:[fOne]
fstp dword ptr [eax]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_858b8c]
fdivr dword ptr [esp + 024h]
fsub dword ptr ds:[fOne]
fstp dword ptr [edx]
jmp short loc_73e3f1
loc_73e3ef:
fstp st(0)
loc_73e3f1:
test edi, edi
jne near ptr loc_73e2b0
loc_73e3f9:
mov ebp, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edi, dword ptr [ebp + 8]
test edi, edi
je near ptr loc_73e554
mov ebx, edi
imul ebx, ebx, 0A18h
loc_73e412:
mov eax, dword ptr [ebp + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebx, 0A18h
test cl, cl
js near ptr loc_73e54c
mov esi, dword ptr [ebp]
add esi, ebx
je near ptr loc_73e54c
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je near ptr loc_73e54c
push esi
call near ptr _ZN7CDarkel34ThisVehicleShouldBeKilledForFrenzyEPK8CVehicle
add esp, 4
test al, al
je near ptr loc_73e54c
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_73e464
add eax, 030h
jmp short loc_73e467
loc_73e464:
lea eax, [esi + 4]
loc_73e467:
push 1
push 1
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea ecx, [esp + 030h]
push ecx
push eax
call near ptr _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb
add esp, 018h
test al, al
je near ptr loc_73e54c
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 030h]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 034h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_73e54a
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_73e4c6
add eax, 030h
jmp short loc_73e4c9
loc_73e4c6:
lea eax, [esi + 4]
loc_73e4c9:
fld dword ptr [eax]
fsub dword ptr [esp + 03Ch]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 040h]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 038h]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_73e54a
mov eax, dword ptr [esp + 048h]
fstp dword ptr [esp + 010h]
test eax, eax
mov dword ptr [esp + 014h], esi
je short loc_73e54c
fild dword ptr ds:[unk_c17044]
mov edx, dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858b8c]
fdivr dword ptr [esp + 020h]
fsub dword ptr ds:[fOne]
fstp dword ptr [eax]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_858b8c]
fdivr dword ptr [esp + 024h]
fsub dword ptr ds:[fOne]
fstp dword ptr [edx]
jmp short loc_73e54c
loc_73e54a:
fstp st(0)
loc_73e54c:
test edi, edi
jne near ptr loc_73e412
loc_73e554:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
.text ends
end
