.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEntity__SetOrientation:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN4CPed15GetBonePositionER5RwV3djb:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern sub_5fde20:near
extern sub_68b7e0:near
public CTaskSimpleArrestPed__m1C
public loc_68b8ed
public loc_68b8ff
public loc_68b914
public loc_68b928
public loc_68b97c
public loc_68b985
.text segment byte public use32 'CODE'
CTaskSimpleArrestPed__m1C:
sub esp, 0Ch
push edi
mov edi, ecx
mov al, byte ptr [edi + 0Ch]
test al, al
jne near ptr loc_68b97c
mov eax, dword ptr [edi + 010h]
test eax, eax
push esi
jne short loc_68b8ff
mov esi, dword ptr [esp + 018h]
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
lea ecx, [eax + esi*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
je short loc_68b8ed
push 0
push 0Ah
push 016h
mov ecx, esi
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 016h
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
loc_68b8ed:
push esi
mov ecx, edi
call near ptr sub_68b7e0
pop esi
xor al, al
pop edi
add esp, 0Ch
ret 4
loc_68b8ff:
mov ecx, dword ptr [edi + 8]
test ecx, ecx
je short loc_68b914
push 0
push 3
lea edx, [esp + 010h]
push edx
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
loc_68b914:
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_68b985
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_68b928:
mov ecx, dword ptr [ecx + 4]
mov edx, dword ptr [eax]
mov eax, dword ptr [esp + 0Ch]
push ecx
mov ecx, dword ptr [esp + 0Ch]
push edx
push eax
push ecx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fst dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
fst dword ptr [esi + 055Ch]
add esp, 010h
fstp dword ptr [esi + 0558h]
push edx
push 0
push 0
mov ecx, esi
call near ptr CEntity__SetOrientation
mov eax, dword ptr [edi + 010h]
fld dword ptr [eax + 018h]
push ecx
lea ecx, [esp + 0Ch]
fstp dword ptr [esp]
push ecx
lea ecx, [esi + 050Ch]
call near ptr sub_5fde20
pop esi
loc_68b97c:
xor al, al
pop edi
add esp, 0Ch
ret 4
loc_68b985:
add eax, 030h
jmp short loc_68b928
db 090h,090h,090h,090h,090h,090h
.text ends
end
