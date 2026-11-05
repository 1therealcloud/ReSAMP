.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN26CTaskSimpleThrowProjectile9StartAnimEP4CPed:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CWeapon4FireEP7CEntityP7CVectorS3_S1_S3_S3_:near
extern _ZNK4CPed8IsPlayerEv:near
extern g_blendDistInv_:byte
extern sub_509760:near
public _ZN26CTaskSimpleThrowProjectile10ProcessPedEP4CPed
public loc_62af8c
public loc_62af97
public loc_62afb1
public loc_62afc5
public loc_62afd3
public loc_62b01e
public loc_62b02d
public loc_62b03f
public loc_62b052
public loc_62b055
public loc_62b068
public loc_62b119
public loc_62b13a
public loc_62b13c
.text segment byte public use32 'CODE'
_ZN26CTaskSimpleThrowProjectile10ProcessPedEP4CPed:
sub esp, 018h
push ebx
push esi
push edi
mov edi, dword ptr [esp + 028h]
movsx eax, byte ptr [edi + 0718h]
imul eax, eax, 01Ch
mov eax, dword ptr [eax + edi*1 + 05A0h]
push 1
push eax
mov ebx, ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov esi, eax
mov al, byte ptr [ebx + 8]
add esp, 8
test al, al
jne short loc_62af8c
mov ecx, dword ptr [esi + 018h]
shr ecx, 8
test cl, 1
jne short loc_62af97
loc_62af8c:
pop edi
pop esi
mov al, 1
pop ebx
add esp, 018h
ret 4
loc_62af97:
mov ecx, dword ptr [ebx + 0Ch]
test ecx, ecx
jne short loc_62afb1
push edi
mov ecx, ebx
call near ptr _ZN26CTaskSimpleThrowProjectile9StartAnimEP4CPed
pop edi
pop esi
xor al, al
pop ebx
add esp, 018h
ret 4
loc_62afb1:
mov ax, word ptr [ecx + 02Ch]
cmp ax, 0E5h
je short loc_62afc5
cmp ax, 0E6h
jne near ptr loc_62b13c
loc_62afc5:
cmp ax, 0E6h
fld dword ptr [esi + 048h]
jne short loc_62afd3
fstp st(0)
fld dword ptr [esi + 054h]
loc_62afd3:
fcom dword ptr [ecx + 020h]
fnstsw ax
test ah, 5
jp near ptr loc_62b13a
fld dword ptr [ecx + 028h]
fsubr dword ptr [ecx + 020h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jp near ptr loc_62b13c
test byte ptr [ecx + 02Eh], 1
je near ptr loc_62b13c
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_62b03f
mov al, byte ptr [ebx + 0Ah]
test al, al
jne short loc_62b01e
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub edx, dword ptr [ebx + 020h]
mov dword ptr [ebx + 020h], edx
loc_62b01e:
mov ecx, dword ptr [ebx + 020h]
mov eax, 0215h
cmp ecx, eax
jle short loc_62b02d
mov dword ptr [ebx + 020h], eax
loc_62b02d:
fild dword ptr [ebx + 020h]
mov eax, dword ptr [edi + 0480h]
fmul dword ptr ds:[g_blendDistInv_]
fstp dword ptr [eax + 02Ch]
loc_62b03f:
mov eax, dword ptr [ebx + 010h]
test eax, eax
je short loc_62b068
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_62b052
lea eax, [ecx + 030h]
jmp short loc_62b055
loc_62b052:
add eax, 4
loc_62b055:
mov edx, dword ptr [eax]
lea ecx, [ebx + 014h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
loc_62b068:
add esi, 024h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 4]
mov eax, dword ptr [esi + 8]
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [edi + 018h]
push ebp
push ecx
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov edx, dword ptr [edi + 04A0h]
mov ebp, eax
mov eax, dword ptr [edx + 014h]
push eax
push ebp
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebp
mov esi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl esi, 6
add eax, esi
push eax
push 1
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 02Ch]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
lea eax, [esp + 03Ch]
push eax
add ebx, 014h
push ebx
mov dword ptr [esp + 044h], 0
mov dword ptr [esp + 048h], 0
mov dword ptr [esp + 04Ch], 0
call near ptr sub_509760
add esp, 028h
pop ebp
test al, al
movsx eax, byte ptr [edi + 0718h]
lea edx, [esp + 0Ch]
lea ecx, [esp + 0Ch]
push 0
je short loc_62b119
push ebx
imul eax, eax, 01Ch
push 0
push ecx
push edx
push edi
lea ecx, [eax + edi*1 + 05A0h]
call near ptr _ZN7CWeapon4FireEP7CEntityP7CVectorS3_S1_S3_S3_
pop edi
pop esi
xor al, al
pop ebx
add esp, 018h
ret 4
loc_62b119:
push 0
imul eax, eax, 01Ch
push 0
push ecx
push edx
push edi
lea ecx, [eax + edi*1 + 05A0h]
call near ptr _ZN7CWeapon4FireEP7CEntityP7CVectorS3_S1_S3_S3_
pop edi
pop esi
xor al, al
pop ebx
add esp, 018h
ret 4
loc_62b13a:
fstp st(0)
loc_62b13c:
pop edi
pop esi
xor al, al
pop ebx
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
