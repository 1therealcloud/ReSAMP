.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CSurfaceData__isGlass:near
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN10CCollision23CalculateTrianglePlanesEP9CColModel:near
extern _ZN11CAutomobile14SetPanelDamageE7ePanelsb:near
extern _ZN14CDamageManager19ProgressPanelDamageEh:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CColLineC2ERK7CVectorS2_:near
extern _ZNK14CDamageManager14GetPanelStatusEi:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_73f480:near
extern fZero:byte
extern g_surfaceInfos:byte
extern sub_40fc80:near
extern sub_412aa0:near
extern sub_413ac0:near
extern unk_858b1c:byte
public _ZN7CWeapon31CheckForShootingVehicleOccupantEPP7CEntityP9CColPoint11eWeaponTypeRK7CVectorS8_
public loc_73f5e1
public loc_73f5f0
public loc_73f6d1
public loc_73f76f
public loc_73f820
public loc_73f868
public loc_73f879
public loc_73f8a3
public loc_73f8ae
public loc_73f8c4
public loc_73f8c6
public loc_73f8ee
.text segment byte public use32 'CODE'
_ZN7CWeapon31CheckForShootingVehicleOccupantEPP7CEntityP9CColPoint11eWeaponTypeRK7CVectorS8_:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_73f480
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 0FCh
push ebx
mov ebx, dword ptr [eax]
mov cl, byte ptr [ebx + 036h]
and cl, 7
cmp cl, 2
jne near ptr loc_73f8ee
push ebp
mov ebp, dword ptr [esp + 0118h]
push esi
push edi
push ebp
lea ecx, [esp + 0C4h]
call near ptr sub_40fc80
mov edx, dword ptr [esp + 012Ch]
mov eax, dword ptr [esp + 0128h]
push edx
push eax
lea ecx, [esp + 0F4h]
mov dword ptr [esp + 038h], 03F800000h
mov byte ptr [esp + 01Bh], 0
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov esi, eax
mov ecx, 8
lea edi, [esp + 038h]
rep movsd
mov eax, dword ptr [ebx + 0460h]
test eax, eax
je near ptr loc_73f5e1
test dword ptr [eax + 0470h], 04000000h
je near ptr loc_73f5e1
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov ecx, dword ptr [eax + 018h]
push ecx
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov edx, dword ptr [ebx + 0460h]
mov edi, eax
mov eax, dword ptr [edx + 0490h]
mov ecx, dword ptr [eax + 014h]
push ecx
push edi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push edi
mov esi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl esi, 6
add eax, esi
push eax
push 1
lea edx, [esp + 030h]
push edx
lea eax, [esp + 034h]
push eax
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
fld dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 038h]
fadd dword ptr ds:[unk_858b1c]
mov edx, dword ptr [esp + 03Ch]
add esp, 020h
push 0FFh
fstp dword ptr [esp + 030h]
push 9
push 0
lea eax, [esp + 030h]
push eax
mov dword ptr [esp + 034h], ecx
push 03E4CCCCDh
lea ecx, [esp + 06Ch]
mov dword ptr [esp + 03Ch], edx
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
lea ecx, [esp + 030h]
push ecx
push ebp
lea edx, [esp + 060h]
push edx
lea eax, [esp + 044h]
push eax
call near ptr sub_412aa0
add esp, 010h
test al, al
je short loc_73f5e1
mov ecx, dword ptr [ebx + 0460h]
mov edx, dword ptr [esp + 011Ch]
mov dword ptr [edx], ecx
mov byte ptr [esp + 013h], 1
loc_73f5e1:
lea ebp, [ebx + 0464h]
mov dword ptr [esp + 014h], 8
nop
loc_73f5f0:
mov eax, dword ptr [ebp]
test eax, eax
je near ptr loc_73f6d1
test dword ptr [eax + 0470h], 04000000h
je near ptr loc_73f6d1
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov eax, dword ptr [eax + 018h]
push eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ecx + 0490h]
mov edi, eax
mov eax, dword ptr [edx + 014h]
push eax
push edi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push edi
mov esi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl esi, 6
add eax, esi
push eax
push 1
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 034h]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
fld dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 03Ch]
fadd dword ptr ds:[unk_858b1c]
mov eax, dword ptr [esp + 038h]
add esp, 020h
push 0FFh
fstp dword ptr [esp + 030h]
push 9
push 0
lea edx, [esp + 030h]
push edx
mov dword ptr [esp + 038h], ecx
push 03E4CCCCDh
lea ecx, [esp + 06Ch]
mov dword ptr [esp + 038h], eax
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esp + 0120h]
lea eax, [esp + 030h]
push eax
push ecx
lea edx, [esp + 060h]
push edx
lea eax, [esp + 044h]
push eax
call near ptr sub_412aa0
add esp, 010h
test al, al
je short loc_73f6d1
mov ecx, dword ptr [ebp]
mov edx, dword ptr [esp + 011Ch]
mov dword ptr [edx], ecx
mov byte ptr [esp + 013h], 1
loc_73f6d1:
mov eax, dword ptr [esp + 014h]
add ebp, 4
dec eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_73f5f0
mov eax, dword ptr [ebx + 0590h]
test eax, eax
jne near ptr loc_73f8c6
mov eax, dword ptr [esp + 012Ch]
mov edx, dword ptr [esp + 0128h]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
mov ecx, dword ptr [ebx + 014h]
fld st(0)
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fst dword ptr [esp + 014h]
fld dword ptr [eax]
fsub dword ptr [edx]
fst dword ptr [esp + 034h]
fxch st(1)
fmul dword ptr [ecx + 014h]
fxch st(2)
fmul dword ptr [ecx + 018h]
faddp st(2), st(0)
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_73f8c4
fld dword ptr [esp + 034h]
fld dword ptr [esp + 014h]
fmul dword ptr [ecx + 024h]
fxch st(2)
fmul dword ptr [ecx + 028h]
faddp st(2), st(0)
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_73f76f
test byte ptr [ebx + 0429h], 4
je near ptr loc_73f8c6
loc_73f76f:
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
mov edi, eax
mov esi, dword ptr [edi + 02Ch]
xor ebp, ebp
cmp word ptr [esi + 4], bp
jle near ptr loc_73f8c6
mov eax, dword ptr [ebx + 014h]
lea ecx, [esp + 078h]
push ecx
push eax
call near ptr _Z6InvertRK7CMatrixRS_
add esp, 8
push eax
lea ecx, [esp + 07Ch]
call near ptr _ZN7CMatrixC2ERKS_
lea edx, [esp + 038h]
push edx
lea eax, [esp + 07Ch]
push eax
lea ecx, [esp + 02Ch]
push ecx
mov dword ptr [esp + 0120h], ebp
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov dword ptr [esp + 044h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 048h], ecx
mov edx, dword ptr [eax + 8]
lea eax, [esp + 054h]
push eax
lea ecx, [esp + 088h]
mov dword ptr [esp + 050h], edx
push ecx
lea edx, [esp + 080h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 060h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 064h], edx
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [esp + 06Ch], eax
call near ptr _ZN10CCollision23CalculateTrianglePlanesEP9CColModel
add esp, 01Ch
cmp word ptr [esi + 4], bp
mov dword ptr [esp + 014h], ebp
jle near ptr loc_73f8ae
jmp short loc_73f820
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_73f820:
movsx edi, word ptr [esp + 014h]
mov ecx, dword ptr [esi + 018h]
movzx edx, byte ptr [ecx + edi*8 + 6]
lea ebp, [edi*8]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isGlass
test al, al
je short loc_73f868
mov ecx, dword ptr [esi + 01Ch]
lea eax, [edi + edi*4]
lea edx, [ecx + eax*2]
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [esi + 014h]
push edx
add eax, ebp
push eax
push ecx
lea edx, [esp + 044h]
push edx
call near ptr sub_413ac0
add esp, 010h
test al, al
jne short loc_73f879
loc_73f868:
mov eax, dword ptr [esp + 014h]
inc eax
cmp ax, word ptr [esi + 4]
mov dword ptr [esp + 014h], eax
jl short loc_73f820
jmp short loc_73f8ae
loc_73f879:
lea esi, [ebx + 05A0h]
push 4
mov ecx, esi
call near ptr _ZN14CDamageManager19ProgressPanelDamageEh
test al, al
je short loc_73f8ae
push 4
mov ecx, esi
call near ptr _ZNK14CDamageManager14GetPanelStatusEi
cmp eax, 2
jne short loc_73f8a3
push 4
mov ecx, esi
call near ptr _ZN14CDamageManager19ProgressPanelDamageEh
loc_73f8a3:
push 1
push 4
mov ecx, ebx
call near ptr _ZN11CAutomobile14SetPanelDamageE7ePanelsb
loc_73f8ae:
lea ecx, [esp + 078h]
mov dword ptr [esp + 0114h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
jmp short loc_73f8c6
loc_73f8c4:
fstp st(0)
loc_73f8c6:
mov al, byte ptr [esp + 013h]
test al, al
pop edi
pop esi
pop ebp
jne short loc_73f8ee
mov eax, dword ptr [esp + 0110h]
lea ecx, [esp + 0B4h]
push ecx
mov ecx, dword ptr [esp + 0118h]
mov dword ptr [eax], ebx
call near ptr sub_40fc80
loc_73f8ee:
mov ecx, dword ptr [esp + 0100h]
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0108h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
