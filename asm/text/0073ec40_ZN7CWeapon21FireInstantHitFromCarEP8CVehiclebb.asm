.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CWeapon19DoDriveByAutoAimingEP7CEntityP8CVehicleP7CVectorS5_b:near
extern _ZN7CWeapon22FireInstantHitFromCar2E7CVectorS0_P8CVehicleP7CEntity:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _rand:near
extern g_blendDistInv_:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_858c84:byte
extern unk_858cc4:byte
extern unk_858cc8:byte
extern unk_858cdc:byte
extern unk_858ee8:byte
extern unk_859bb4:byte
extern unk_8665bc:byte
extern unk_866cac:byte
extern unk_872c64:byte
extern unk_872c68:byte
extern unk_872c6c:byte
public _ZN7CWeapon21FireInstantHitFromCarEP8CVehiclebb
public loc_73ed8a
public loc_73ed98
public loc_73ede9
public loc_73ee06
public loc_73ee0d
public loc_73ee15
public loc_73eee8
public loc_73ef02
public loc_73ef1f
public loc_73ef26
public loc_73ef2e
public loc_73eff7
public loc_73f021
public loc_73f032
public loc_73f039
public loc_73f041
public loc_73f10a
public loc_73f11e
public loc_73f12c
public loc_73f151
public loc_73f1c2
public loc_73f1d9
public loc_73f2a5
public loc_73f2b3
public loc_73f2e3
public loc_73f2fb
public loc_73f2ff
.text segment byte public use32 'CODE'
_ZN7CWeapon21FireInstantHitFromCarEP8CVehiclebb:
sub esp, 038h
mov eax, dword ptr [ecx]
push ebx
push ebp
push esi
push edi
push 1
push eax
mov dword ptr [esp + 01Ch], ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov esi, dword ptr [esp + 054h]
movsx ecx, word ptr [esi + 022h]
mov edi, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ebp, eax
mov eax, dword ptr [esi + 0590h]
add esp, 8
cmp eax, 9
mov dword ptr [esp + 010h], ebp
jne near ptr loc_73f151
mov eax, dword ptr [esi + 0460h]
test eax, eax
je near ptr loc_73ede9
lea edx, [ebp + 024h]
mov ecx, dword ptr [edx]
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 018h]
push eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ecx, dword ptr [esi + 0460h]
mov edx, dword ptr [ecx + 04A0h]
mov ebx, eax
mov eax, dword ptr [edx + 014h]
push eax
push ebx
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebx
mov edi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl edi, 6
add eax, edi
push eax
push 1
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 034h]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 044h]
mov al, byte ptr [esp + 070h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
add esp, 020h
test al, al
fmul dword ptr [esi + 048h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esp + 044h]
fxch st(1)
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 01Ch]
fstp st(0)
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr [ebp + 8]
fld st(0)
je short loc_73ed8a
mov eax, dword ptr [esi + 014h]
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 040h]
fxch st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 018h]
fsub st(0), st(1)
fstp dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 024h], eax
fstp st(0)
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 034h]
fsub dword ptr [esp + 044h]
mov dword ptr [esp + 028h], ecx
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
mov dword ptr [esp + 02Ch], edx
jmp near ptr loc_73f2ff
loc_73ed8a:
mov al, byte ptr [esp + 054h]
test al, al
mov eax, dword ptr [esi + 014h]
jne short loc_73ed98
add eax, 010h
loc_73ed98:
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 040h]
fxch st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 044h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
fld dword ptr [esp + 040h]
mov dword ptr [esp + 024h], eax
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 034h]
fadd dword ptr [esp + 020h]
mov dword ptr [esp + 028h], ecx
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
mov dword ptr [esp + 02Ch], edx
jmp near ptr loc_73f2ff
loc_73ede9:
mov al, byte ptr [esp + 050h]
test al, al
je near ptr loc_73ef02
mov ecx, dword ptr [edi + 03Ch]
cmp ecx, 5
mov eax, dword ptr [edi + 05Ch]
jne short loc_73ee06
mov dword ptr [esp + 054h], eax
jmp short loc_73ee0d
loc_73ee06:
lea edx, [eax + 030h]
mov dword ptr [esp + 054h], edx
loc_73ee0d:
cmp ecx, 5
je short loc_73ee15
add eax, 030h
loc_73ee15:
mov dword ptr [esp + 050h], eax
call near ptr _rand
mov ecx, esi
mov ebx, eax
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [esp + 054h]
fld dword ptr [ecx + 8]
mov edx, dword ptr [esp + 050h]
fadd dword ptr ds:[unk_872c6c]
and ebx, 0FFh
mov dword ptr [esp + 054h], ebx
fild dword ptr [esp + 054h]
lea ecx, [esp + 03Ch]
push ecx
fmul dword ptr ds:[unk_858cdc]
fld dword ptr [edx + 4]
lea edx, [esp + 034h]
fsub dword ptr ds:[g_blendDistInv_]
faddp st(1), st(0)
fld dword ptr [eax + 0Ch]
mov eax, dword ptr [esi + 014h]
fchs
push eax
fsub dword ptr ds:[unk_858c84]
push edx
fstp dword ptr [esp + 048h]
fstp dword ptr [esp + 04Ch]
fstp dword ptr [esp + 050h]
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 044h]
mov dword ptr [esp + 024h], ecx
mov edx, dword ptr [eax + 4]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 048h]
mov dword ptr [esp + 028h], edx
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [eax + 8]
fmul dword ptr [esi + 04Ch]
mov dword ptr [esp + 02Ch], eax
add esp, 0Ch
fstp dword ptr [esp + 044h]
fxch st(1)
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
mov eax, dword ptr [edi + 03Ch]
cmp eax, 5
mov edi, dword ptr [edi + 05Ch]
mov ecx, edi
je short loc_73eee8
lea ecx, [edi + 030h]
add edi, 030h
loc_73eee8:
fld dword ptr [ecx + 8]
fadd dword ptr ds:[unk_858cc8]
fld dword ptr [edi + 4]
fld dword ptr [ebp + 8]
fchs
fstp dword ptr [esp + 03Ch]
jmp near ptr loc_73f11e
loc_73ef02:
mov al, byte ptr [esp + 054h]
test al, al
je near ptr loc_73f021
mov eax, dword ptr [edi + 03Ch]
cmp eax, 5
mov ebp, dword ptr [edi + 05Ch]
jne short loc_73ef1f
mov dword ptr [esp + 054h], ebp
jmp short loc_73ef26
loc_73ef1f:
lea ecx, [ebp + 030h]
mov dword ptr [esp + 054h], ecx
loc_73ef26:
cmp eax, 5
je short loc_73ef2e
add ebp, 030h
loc_73ef2e:
call near ptr _rand
mov ecx, esi
mov ebx, eax
call near ptr _ZN7CEntity11GetColModelEv
mov edx, dword ptr [esp + 054h]
fld dword ptr [edx + 8]
and ebx, 0FFh
fadd dword ptr ds:[unk_8665bc]
mov dword ptr [esp + 054h], ebx
fild dword ptr [esp + 054h]
lea ecx, [esp + 03Ch]
push ecx
lea edx, [esp + 034h]
fmul dword ptr ds:[unk_858cdc]
fld dword ptr [ebp + 4]
fsub dword ptr ds:[unk_872c68]
faddp st(1), st(0)
fld dword ptr [eax + 0Ch]
mov eax, dword ptr [esi + 014h]
fadd dword ptr ds:[unk_858c84]
push eax
push edx
fstp dword ptr [esp + 048h]
fstp dword ptr [esp + 04Ch]
fstp dword ptr [esp + 050h]
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 044h]
mov dword ptr [esp + 024h], ecx
mov edx, dword ptr [eax + 4]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 048h]
mov dword ptr [esp + 028h], edx
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [eax + 8]
fmul dword ptr [esi + 04Ch]
mov dword ptr [esp + 02Ch], eax
add esp, 0Ch
fstp dword ptr [esp + 044h]
fxch st(1)
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
mov eax, dword ptr [edi + 03Ch]
cmp eax, 5
mov edi, dword ptr [edi + 05Ch]
mov ecx, edi
je short loc_73eff7
lea ecx, [edi + 030h]
add edi, 030h
loc_73eff7:
fld dword ptr [ecx + 8]
mov eax, dword ptr [esi + 014h]
fadd dword ptr ds:[unk_858b8c]
mov ecx, dword ptr [esp + 010h]
fld dword ptr [edi + 4]
lea edx, [esp + 03Ch]
fld dword ptr [ecx + 8]
push edx
push eax
lea eax, [esp + 038h]
fstp dword ptr [esp + 044h]
push eax
jmp near ptr loc_73f12c
loc_73f021:
mov ecx, dword ptr [edi + 03Ch]
cmp ecx, 5
mov eax, dword ptr [edi + 05Ch]
jne short loc_73f032
mov dword ptr [esp + 054h], eax
jmp short loc_73f039
loc_73f032:
lea edx, [eax + 030h]
mov dword ptr [esp + 054h], edx
loc_73f039:
cmp ecx, 5
je short loc_73f041
add eax, 030h
loc_73f041:
mov ecx, esi
mov dword ptr [esp + 050h], eax
call near ptr _ZN7CEntity11GetColModelEv
mov ebx, eax
call near ptr _rand
mov ecx, dword ptr [esp + 054h]
fld dword ptr [ecx + 8]
mov edx, dword ptr [esp + 050h]
fadd dword ptr ds:[unk_866cac]
and eax, 0FFh
fld dword ptr [ebx + 010h]
mov dword ptr [esp + 054h], eax
fadd dword ptr [edx + 4]
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 03Ch]
push ecx
fadd dword ptr ds:[unk_858cc4]
push eax
fild dword ptr [esp + 05Ch]
lea edx, [esp + 038h]
push edx
fmul dword ptr ds:[unk_858cdc]
fsub dword ptr ds:[unk_858ee8]
fstp dword ptr [esp + 048h]
fstp dword ptr [esp + 04Ch]
fstp dword ptr [esp + 050h]
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 044h]
mov dword ptr [esp + 024h], ecx
mov edx, dword ptr [eax + 4]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 048h]
mov dword ptr [esp + 028h], edx
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [eax + 8]
fmul dword ptr [esi + 04Ch]
mov dword ptr [esp + 02Ch], eax
add esp, 0Ch
fstp dword ptr [esp + 044h]
fxch st(1)
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
mov eax, dword ptr [edi + 03Ch]
cmp eax, 5
mov edi, dword ptr [edi + 05Ch]
je short loc_73f10a
add edi, 030h
loc_73f10a:
fld dword ptr [edi + 8]
mov dword ptr [esp + 03Ch], 0
fadd dword ptr ds:[unk_858b8c]
fld dword ptr [ebp + 8]
loc_73f11e:
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 03Ch]
push ecx
push eax
lea edx, [esp + 038h]
push edx
loc_73f12c:
fstp dword ptr [esp + 04Ch]
fstp dword ptr [esp + 050h]
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 030h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 034h], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
jmp near ptr loc_73f2fb
loc_73f151:
mov al, byte ptr [esp + 054h]
test al, al
je short loc_73f1c2
lea ecx, [ebp + 024h]
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 03Ch], edx
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_859bb4]
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 044h], ecx
fstp dword ptr [esp + 030h]
mov edx, dword ptr [esp + 030h]
fld dword ptr [esp + 040h]
mov dword ptr [esp + 018h], edx
fmul dword ptr ds:[unk_859bb4]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 044h]
mov eax, dword ptr [esp + 034h]
fmul dword ptr ds:[unk_859bb4]
mov dword ptr [esp + 01Ch], eax
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 038h]
fsub dword ptr ds:[unk_858b1c]
mov dword ptr [esp + 020h], ecx
fstp dword ptr [esp + 020h]
jmp short loc_73f1d9
loc_73f1c2:
lea edx, [ebp + 024h]
mov eax, dword ptr [edx]
mov dword ptr [esp + 018h], eax
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 020h], edx
loc_73f1d9:
mov eax, dword ptr [esi + 0460h]
mov ecx, dword ptr [eax + 018h]
push ecx
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov edx, dword ptr [esi + 0460h]
mov ebx, eax
mov eax, dword ptr [edx + 04A0h]
mov ecx, dword ptr [eax + 014h]
push ecx
push ebx
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebx
mov edi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl edi, 6
add eax, edi
push eax
push 1
lea edx, [esp + 030h]
push edx
lea eax, [esp + 034h]
push eax
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 044h]
mov al, byte ptr [esp + 070h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
add esp, 020h
test al, al
fmul dword ptr [esi + 048h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esp + 044h]
fxch st(1)
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr [ebp + 8]
fld st(0)
je short loc_73f2a5
mov eax, dword ptr [esi + 014h]
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 034h]
fxch st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 018h]
fsub st(0), st(1)
fstp dword ptr [esp + 03Ch]
fstp st(0)
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 038h]
jmp short loc_73f2e3
loc_73f2a5:
mov al, byte ptr [esp + 054h]
test al, al
mov eax, dword ptr [esi + 014h]
jne short loc_73f2b3
add eax, 010h
loc_73f2b3:
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 034h]
fxch st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 038h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 020h]
loc_73f2e3:
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 040h]
fstp dword ptr [esp + 044h]
mov eax, dword ptr [esp + 044h]
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 028h], edx
loc_73f2fb:
mov dword ptr [esp + 02Ch], eax
loc_73f2ff:
call near ptr _rand
mov edi, eax
call near ptr _rand
and eax, 0FFh
mov dword ptr [esp + 054h], eax
fild dword ptr [esp + 054h]
and edi, 0FFh
mov dword ptr [esp + 054h], edi
fmul dword ptr ds:[unk_858c58]
fsub dword ptr ds:[unk_872c64]
fstp dword ptr [esp + 03Ch]
fild dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858c58]
fsub dword ptr ds:[unk_872c64]
fstp dword ptr [esp + 040h]
call near ptr _rand
and eax, 0FFh
mov dword ptr [esp + 054h], eax
fild dword ptr [esp + 054h]
push 0
lea ecx, [esp + 028h]
push ecx
fmul dword ptr ds:[unk_858c58]
lea edx, [esp + 020h]
push edx
push esi
fsub dword ptr ds:[unk_872c64]
push -1
fld dword ptr [esp + 050h]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 040h]
fadd st(0), st(1)
fstp dword ptr [esp + 040h]
fstp st(0)
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
call near ptr _ZN7CWeapon19DoDriveByAutoAimingEP7CEntityP8CVehicleP7CVectorS5_b
mov eax, dword ptr [esi + 0460h]
mov edx, dword ptr [esp + 038h]
add esp, 014h
push eax
mov eax, dword ptr [esp + 02Ch]
push esi
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 030h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 034h]
call near ptr _ZN7CWeapon22FireInstantHitFromCar2E7CVectorS0_P8CVehicleP7CEntity
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 038h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
