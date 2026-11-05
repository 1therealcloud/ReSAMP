.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixCreatev:near
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN10FxSystem_c11PlayAndKillEv:near
extern _ZN10FxSystem_c17SetLocalParticlesEh:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN10FxSystem_c9SetMatrixEP11RwMatrixTag:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN15CTaskSimpleSwim14CreateFxSystemEP4CPedP11RwMatrixTag:near
extern _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij:near
extern _ZN4Fx_c18TriggerWaterSplashER7CVector:near
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN8CGeneral10LimitAngleEf:near
extern _ZN8CGeneral21GetAngleBetweenPointsEffff:near
extern _ZNK4CPed8IsPlayerEv:near
extern __ftol2:near
extern _eh_handler_68aa70:near
extern aWater_swim:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern g_fx:byte
extern g_fxMan:byte
extern pBubbleFx:byte
extern pWakeFx:byte
extern random:near
extern smoke:byte
extern unk_858628:byte
extern unk_858b8c:byte
extern unk_858ee8:byte
extern unk_859040:byte
extern unk_85a994:byte
extern unk_c19684:byte
public _ZN15CTaskSimpleSwim14ProcessEffectsEP4CPed
public loc_68aab8
public loc_68aada
public loc_68ab05
public loc_68ab08
public loc_68ab3c
public loc_68ab46
public loc_68ab81
public loc_68ab98
public loc_68aba3
public loc_68abb2
public loc_68abc0
public loc_68ac27
public loc_68ac6d
public loc_68acf3
public loc_68ad3b
public loc_68ae8b
public loc_68ae8e
public loc_68aee8
public loc_68aeec
public loc_68af3d
public loc_68af8e
public loc_68afd6
public loc_68afdb
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleSwim14ProcessEffectsEP4CPed:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_68aa70
push eax
mov dword ptr fs:[0], esp
sub esp, 058h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 078h]
mov eax, dword ptr [edi + 014h]
xor ebx, ebx
cmp eax, ebx
mov esi, ecx
je short loc_68aab8
lea ecx, [eax + 010h]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 020h], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 024h], ecx
fld dword ptr [esp + 024h]
jmp short loc_68aada
loc_68aab8:
fld dword ptr [edi + 010h]
fld dword ptr [edi + 010h]
fsin
fstp dword ptr [esp + 078h]
fcos
fld dword ptr [esp + 078h]
fchs
fstp dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
fld dword ptr ds:[fZero]
loc_68aada:
cmp eax, ebx
fmul dword ptr ds:[unk_858ee8]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858ee8]
fstp dword ptr [esp + 078h]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858ee8]
fstp dword ptr [esp + 040h]
je short loc_68ab05
add eax, 030h
jmp short loc_68ab08
loc_68ab05:
lea eax, [edi + 4]
loc_68ab08:
fadd dword ptr [eax + 8]
fld dword ptr [esp + 078h]
fadd dword ptr [eax + 4]
fld dword ptr [esp + 040h]
fadd dword ptr [eax]
mov eax, dword ptr [edi + 0480h]
cmp eax, ebx
fstp dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
fst dword ptr [esp + 024h]
je short loc_68ab3c
mov edx, dword ptr [eax + 090h]
fstp st(0)
mov dword ptr [esp + 024h], edx
jmp short loc_68ab46
loc_68ab3c:
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 024h]
loc_68ab46:
cmp word ptr [esi + 0Ah], bx
jne short loc_68aba3
call near ptr _Z14RwMatrixCreatev
mov ebp, eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ebp + 030h], eax
mov ecx, dword ptr [esp + 020h]
mov dword ptr [ebp + 034h], ecx
mov edx, dword ptr [esp + 024h]
push ebp
mov dword ptr [ebp + 038h], edx
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
mov eax, dword ptr [esi + 05Ch]
add esp, 4
cmp eax, ebx
jne short loc_68ab81
push ebp
push edi
mov ecx, esi
call near ptr _ZN15CTaskSimpleSwim14CreateFxSystemEP4CPedP11RwMatrixTag
loc_68ab81:
mov ecx, dword ptr [esi + 05Ch]
cmp ecx, ebx
je short loc_68ab98
push ebp
call near ptr _ZN10FxSystem_c9SetMatrixEP11RwMatrixTag
mov ecx, dword ptr [esi + 05Ch]
push 1
call near ptr _ZN10FxSystem_c17SetLocalParticlesEh
loc_68ab98:
push ebp
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
add esp, 4
jmp short loc_68abb2
loc_68aba3:
mov ecx, dword ptr [esi + 05Ch]
cmp ecx, ebx
je short loc_68abb2
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 05Ch], ebx
loc_68abb2:
mov ax, word ptr [esi + 0Ah]
db 066h,03Dh,03h,00h ; cmp ax, 3
je short loc_68abc0
mov byte ptr [esi + 060h], 0
loc_68abc0:
db 066h,03Dh,01h,00h ; cmp ax, 1
je near ptr loc_68ad3b
db 066h,03Dh,02h,00h ; cmp ax, 2
je near ptr loc_68ad3b
db 066h,03Dh,03h,00h ; cmp ax, 3
jne short loc_68ac27
mov al, byte ptr [esi + 060h]
test al, al
jne near ptr loc_68afdb
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 028h], eax
lea eax, [esp + 028h]
mov dword ptr [esp + 02Ch], ecx
push eax
mov ecx, offset g_fx
mov dword ptr [esp + 034h], edx
call near ptr _ZN4Fx_c18TriggerWaterSplashER7CVector
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push ebx
mov byte ptr [esi + 060h], 1
push 04Bh
lea ecx, [edi + 0138h]
jmp near ptr loc_68afd6
loc_68ac27:
db 066h,03Dh,04h,00h ; cmp ax, 4
jne near ptr loc_68afdb
mov ecx, edi
mov esi, 5
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_68ac6d
mov esi, dword ptr [edi + 0480h]
push 8
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fdivr dword ptr [esi + 044h]
add esp, 4
fmul dword ptr ds:[unk_858628]
fsubr dword ptr ds:[unk_858628]
fmul dword ptr ds:[unk_859040]
call near ptr __ftol2
mov esi, eax
loc_68ac6d:
push 064h
push ebx
call near ptr random
add esp, 8
cmp eax, esi
jge near ptr loc_68afdb
mov ecx, dword ptr [edi + 018h]
push ecx
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
push eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
add eax, 0F0h
mov edx, dword ptr [eax]
mov dword ptr [esp + 048h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 04Ch], ecx
mov edx, dword ptr [eax + 8]
mov al, byte ptr ds:[unk_c19684]
add esp, 8
test al, 1
mov dword ptr [esp + 048h], edx
jne short loc_68acf3
or dword ptr ds:[unk_c19684], 1
push 03F000000h
push ebx
push 03E99999Ah
push 03E800000h
push 03F800000h
push 03F800000h
push 03F800000h
mov ecx, offset smoke
mov dword ptr [esp + 08Ch], ebx
call near ptr _ZN11FxPrtMult_cC2Efffffff
mov dword ptr [esp + 070h], 0FFFFFFFFh
loc_68acf3:
push ebx
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
push offset smoke
push ebx
lea eax, [esp + 04Ch]
push eax
lea ecx, [esp + 05Ch]
push ecx
mov ecx, dword ptr ds:[pBubbleFx]
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 058h], 0
mov dword ptr [esp + 05Ch], 040000000h
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
jmp near ptr loc_68afdb
loc_68ad3b:
mov eax, dword ptr [edi + 014h]
add eax, 010h
mov edx, eax
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
push ebx
push ebx
push ecx
push eax
mov dword ptr [esp + 040h], edx
call near ptr _ZN8CGeneral21GetAngleBetweenPointsEffff
fstp dword ptr [esp + 088h]
mov eax, dword ptr [esp + 088h]
push eax
call near ptr _ZN8CGeneral10LimitAngleEf
fadd dword ptr ds:[unk_85a994]
add esp, 014h
push 03F000000h
push ebx
fstp dword ptr [esp + 080h]
push 03ECCCCCDh
push 03E4CCCCDh
push 03F800000h
push 03F800000h
push 03F800000h
lea ecx, [esp + 068h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
mov ecx, dword ptr [esp + 078h]
push ebx
push 03F19999Ah
push 03F99999Ah
push ecx
lea edx, [esp + 05Ch]
push edx
push ebx
lea eax, [esp + 040h]
push eax
lea ecx, [esp + 038h]
push ecx
mov ecx, dword ptr ds:[pWakeFx]
mov dword ptr [esp + 048h], 0
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 050h], 0
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push ebx
lea ecx, [edi + 0138h]
push 04Ch
mov dword ptr [esp + 02Ch], ecx
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
cmp word ptr [esi + 0Ah], 2
jne near ptr loc_68afdb
mov eax, dword ptr [edi + 018h]
push eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov esi, eax
push 018h
push esi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push esi
mov ebp, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
push 022h
shl ebp, 6
push esi
lea ebx, [eax + ebp*1 + 030h]
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push esi
mov ebp, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl ebp, 6
lea edx, [eax + ebp*1 + 030h]
push 035h
push esi
mov dword ptr [esp + 038h], edx
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push esi
mov ebp, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl ebp, 6
lea eax, [eax + ebp*1 + 030h]
push 02Bh
push esi
mov dword ptr [esp + 048h], eax
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push esi
mov ebp, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl ebp, 6
lea ebp, [eax + ebp*1 + 030h]
mov eax, dword ptr [edi + 014h]
add esp, 034h
test eax, eax
je short loc_68ae8b
add eax, 030h
jmp short loc_68ae8e
loc_68ae8b:
lea eax, [edi + 4]
loc_68ae8e:
mov ecx, dword ptr [eax + 8]
fld dword ptr [ebx + 8]
mov dword ptr [esp + 078h], ecx
fsub dword ptr [esp + 078h]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_68aee8
push 0
push 0
push ebx
push offset aWater_swim
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
je short loc_68aee8
mov ecx, eax
call near ptr _ZN10FxSystem_c11PlayAndKillEv
mov esi, dword ptr [esp + 010h]
push 0
push 0
push 0
push 0
push 03F800000h
push 0
push 04Ah
mov ecx, esi
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
jmp short loc_68aeec
loc_68aee8:
mov esi, dword ptr [esp + 010h]
loc_68aeec:
mov ecx, dword ptr [esp + 014h]
fld dword ptr [ecx + 8]
fsub dword ptr [esp + 078h]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_68af3d
push 0
push 0
push ecx
push offset aWater_swim
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
je short loc_68af3d
mov ecx, eax
call near ptr _ZN10FxSystem_c11PlayAndKillEv
push 0
push 0
push 0
push 0
push 03F800000h
push 0
push 04Ah
mov ecx, esi
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
loc_68af3d:
mov ecx, dword ptr [esp + 018h]
fld dword ptr [ecx + 8]
fsub dword ptr [esp + 078h]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_68af8e
push 0
push 0
push ecx
push offset aWater_swim
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
je short loc_68af8e
mov ecx, eax
call near ptr _ZN10FxSystem_c11PlayAndKillEv
push 0
push 0
push 0
push 0
push 03F800000h
push 0
push 04Ah
mov ecx, esi
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
loc_68af8e:
fld dword ptr [ebp + 8]
fsub dword ptr [esp + 078h]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_68afdb
push 0
push 0
push ebp
push offset aWater_swim
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
je short loc_68afdb
mov ecx, eax
call near ptr _ZN10FxSystem_c11PlayAndKillEv
push 0
push 0
push 0
push 0
push 03F800000h
push 0
push 04Ah
mov ecx, esi
loc_68afd6:
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
loc_68afdb:
mov ecx, dword ptr [esp + 068h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 064h
ret 4
.text ends
end
