.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CProjectileInfo13AddProjectileEP7CEntity11eWeaponType7CVectorfPS3_S1_:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern sub_412970:near
extern unk_858a14:byte
extern unk_858b90:byte
extern unk_858ce8:byte
extern unk_858f48:byte
public sub_42b270
public loc_42b28c
public loc_42b2c3
public loc_42b2d0
public loc_42b313
public loc_42b33a
public loc_42b344
public loc_42b3a7
public loc_42b417
public loc_42b463
.text segment byte public use32 'CODE'
sub_42b270:
sub esp, 030h
push ebx
push esi
push edi
mov edi, dword ptr [esp + 040h]
mov al, byte ptr [edi + 0513h]
cmp al, 4
je short loc_42b28c
test al, al
jne near ptr loc_42b463
loc_42b28c:
mov eax, 010624DD3h
mul dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
mov ecx, edx
mov eax, 010624DD3h
mul dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr ecx, 4
shr edx, 4
cmp edx, ecx
je near ptr loc_42b463
mov ebx, dword ptr [esp + 044h]
mov esi, dword ptr [ebx + 014h]
test esi, esi
lea edx, [esi + 030h]
jne short loc_42b2c3
lea edx, [ebx + 4]
loc_42b2c3:
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_42b2d0
lea eax, [edi + 4]
loc_42b2d0:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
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
fcomp dword ptr ds:[unk_858a14]
fnstsw ax
test ah, 5
jp near ptr loc_42b463
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_42b313
lea eax, [edi + 4]
loc_42b313:
test esi, esi
fld dword ptr [ecx + 018h]
fadd dword ptr [eax + 8]
lea edx, [esi + 030h]
fld dword ptr [ecx + 014h]
fadd dword ptr [eax + 4]
fld dword ptr [eax]
fadd dword ptr [ecx + 010h]
fstp dword ptr [esp + 030h]
fstp dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
jne short loc_42b33a
lea edx, [ebx + 4]
loc_42b33a:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_42b344
lea eax, [edi + 4]
loc_42b344:
push edx
lea edx, [esp + 034h]
push edx
push eax
call near ptr sub_412970
fcomp dword ptr ds:[unk_858f48]
add esp, 0Ch
fnstsw ax
test ah, 5
jp near ptr loc_42b463
mov eax, 010624DD3h
mul dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [edi + 014h]
lea ecx, [eax + 010h]
shr edx, 4
and dl, 1
test eax, eax
fld dword ptr [ecx]
fmul dword ptr ds:[unk_858b90]
lea esi, [eax + 030h]
fld dword ptr [ecx + 4]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 028h]
fld dword ptr [ecx + 8]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 02Ch]
jne short loc_42b3a7
lea esi, [edi + 4]
loc_42b3a7:
test dl, dl
fadd dword ptr [esi]
fld dword ptr [esp + 028h]
fadd dword ptr [esi + 4]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esi + 8]
fstp dword ptr [esp + 020h]
fld dword ptr [eax]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp + 0Ch]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_858ce8]
fld dword ptr [eax + 8]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp + 014h]
je short loc_42b417
fld dword ptr [esp + 0Ch]
fchs
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 0Ch], eax
fchs
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
mov edx, dword ptr [esp + 028h]
fchs
mov dword ptr [esp + 010h], edx
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
fld dword ptr [esp + 010h]
mov dword ptr [esp + 014h], eax
loc_42b417:
fld dword ptr [esp + 0Ch]
push 0
fadd st(0), st(3)
push ecx
push 03F800000h
sub esp, 0Ch
fstp dword ptr [esp + 030h]
mov edx, dword ptr [esp + 030h]
mov ecx, esp
fadd st(0), st(1)
mov dword ptr [ecx], edx
push 013h
push edi
fstp dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 4], eax
fstp st(0)
fstp st(0)
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 040h]
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 8], edx
call near ptr _ZN15CProjectileInfo13AddProjectileEP7CEntity11eWeaponType7CVectorfPS3_S1_
add esp, 020h
loc_42b463:
pop edi
pop esi
pop ebx
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
