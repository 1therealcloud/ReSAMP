.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Scale_0:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10FxSystem_c12SetConstTimeEhf:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern aOverheat_car:byte
extern aOverheat_car_el:byte
extern fOne:byte
extern g_fxMan:byte
extern sub_4aa730:near
extern unk_859f80:byte
extern unk_862d20:byte
extern unk_86c340:byte
public _ZN8CVehicle26AddDamagedVehicleParticlesEv
public loc_6d2abc
public loc_6d2aee
public loc_6d2af0
public loc_6d2b3d
public loc_6d2b47
public loc_6d2b5d
public loc_6d2bc9
public loc_6d2be2
.text segment byte public use32 'CODE'
_ZN8CVehicle26AddDamagedVehicleParticlesEv:
sub esp, 018h
push esi
mov esi, ecx
cmp dword ptr [esi + 0594h], 4
je near ptr loc_6d2be2
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_862d20]
fnstsw ax
test ah, 5
jp near ptr loc_6d2bc9
mov eax, dword ptr [esi + 0384h]
mov cl, byte ptr [eax + 075h]
xor dl, dl
cmp cl, 045h
jne short loc_6d2abc
mov dl, 1
loc_6d2abc:
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 5
jnp near ptr loc_6d2bc9
mov eax, dword ptr [esi + 040h]
test ah, 1
jne near ptr loc_6d2bc9
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_6d2aee
mov eax, dword ptr [eax + 4]
add eax, 010h
jmp short loc_6d2af0
loc_6d2aee:
xor eax, eax
loc_6d2af0:
mov ecx, dword ptr [esi + 0578h]
test ecx, ecx
jne short loc_6d2b5d
test eax, eax
je short loc_6d2b5d
movsx ecx, word ptr [esi + 022h]
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [ecx + 05Ch]
add ecx, 054h
test dl, dl
push edi
mov edi, dword ptr [ecx]
mov dword ptr [esp + 8], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [esp + 0Ch], edi
mov ecx, dword ptr [ecx + 8]
pop edi
push 0
mov dword ptr [esp + 010h], ecx
mov ecx, offset g_fxMan
push eax
je short loc_6d2b3d
lea edx, [esp + 0Ch]
push edx
push offset aOverheat_car_el
jmp short loc_6d2b47
loc_6d2b3d:
lea eax, [esp + 0Ch]
push eax
push offset aOverheat_car
loc_6d2b47:
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
mov ecx, eax
test ecx, ecx
mov dword ptr [esi + 0578h], eax
je short loc_6d2b5d
call near ptr _ZN10FxSystem_c4PlayEv
loc_6d2b5d:
mov ecx, dword ptr [esi + 0578h]
test ecx, ecx
je short loc_6d2be2
fld dword ptr [esi + 04C0h]
push ecx
fsub dword ptr ds:[unk_859f80]
fmul dword ptr ds:[unk_86c340]
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp]
push 1
call near ptr _ZN10FxSystem_c12SetConstTimeEhf
push 042480000h
lea ecx, [esi + 044h]
push ecx
lea edx, [esp + 018h]
push edx
call near ptr CVector__Scale_0
mov ecx, dword ptr [eax]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 4]
add esp, 0Ch
lea ecx, [esp + 4]
mov dword ptr [esp + 8], edx
mov eax, dword ptr [eax + 8]
push ecx
mov ecx, dword ptr [esi + 0578h]
mov dword ptr [esp + 010h], eax
call near ptr sub_4aa730
pop esi
add esp, 018h
ret
loc_6d2bc9:
mov ecx, dword ptr [esi + 0578h]
test ecx, ecx
je short loc_6d2be2
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 0578h], 0
loc_6d2be2:
pop esi
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
