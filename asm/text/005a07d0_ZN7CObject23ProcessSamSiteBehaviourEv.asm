.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Add:near
extern _Pi:byte
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN15CProjectileInfo13AddProjectileEP7CEntity11eWeaponType7CVectorfPS3_S1_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN7CObject22bArea51SamSiteDisabledE:byte
extern _ZN7CObject31bAircraftCarrierSamSiteDisabledE:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _ZNK16CPedIntelligence14GetTaskJetPackEv:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _minusPi:byte
extern _twoPi:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern unk_858b1c:byte
extern unk_858b4c:byte
extern unk_858bb0:byte
extern unk_858ca0:byte
extern unk_858fe4:byte
extern unk_859948:byte
extern unk_866fc4:byte
public _ZN7CObject23ProcessSamSiteBehaviourEv
public loc_5a07f6
public loc_5a080f
public loc_5a0876
public loc_5a089d
public loc_5a08b4
public loc_5a08c1
public loc_5a08e2
public loc_5a0900
public loc_5a090a
public loc_5a091b
public loc_5a091e
public loc_5a0928
public loc_5a0960
public loc_5a0977
public loc_5a0990
public loc_5a09a7
public loc_5a09c8
public loc_5a09ea
public loc_5a09f0
public loc_5a09f8
public loc_5a09fa
public loc_5a0a06
public loc_5a0a0a
public loc_5a0a38
public loc_5a0a40
public loc_5a0a5c
public loc_5a0a69
public loc_5a0aab
public loc_5a0b43
.text segment byte public use32 'CODE'
_ZN7CObject23ProcessSamSiteBehaviourEv:
sub esp, 034h
push ebx
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0140h]
xor ebx, ebx
test ah, 4
jne near ptr loc_5a0b43
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_5a07f6
lea eax, [edi + 4]
loc_5a07f6:
fld dword ptr [eax]
fcomp dword ptr ds:[unk_859948]
fnstsw ax
mov al, byte ptr ds:[_ZN7CObject31bAircraftCarrierSamSiteDisabledE]
test ah, 5
jnp short loc_5a080f
mov al, byte ptr ds:[_ZN7CObject22bArea51SamSiteDisabledE]
loc_5a080f:
test al, al
jne near ptr loc_5a0b43
mov eax, dword ptr [ecx + 014h]
mov ecx, dword ptr [ecx + 010h]
push eax
push ecx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esp + 018h]
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 010h
test eax, eax
je short loc_5a0876
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov ecx, eax
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 2
je short loc_5a0876
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov ecx, eax
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 1
je short loc_5a0876
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
jmp short loc_5a089d
loc_5a0876:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 047Ch]
add esp, 4
call near ptr _ZNK16CPedIntelligence14GetTaskJetPackEv
test eax, eax
je near ptr loc_5a09fa
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
loc_5a089d:
mov ebx, eax
test ebx, ebx
je near ptr loc_5a09fa
mov ecx, dword ptr [ebx + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_5a08b4
lea edx, [ebx + 4]
loc_5a08b4:
mov esi, dword ptr [edi + 014h]
test esi, esi
lea eax, [esi + 030h]
jne short loc_5a08c1
lea eax, [edi + 4]
loc_5a08c1:
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_858ca0]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 041h
je near ptr loc_5a09f8
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_5a08e2
lea eax, [ebx + 4]
loc_5a08e2:
fld dword ptr [eax + 4]
fcomp dword ptr ds:[unk_866fc4]
fnstsw ax
test ah, 041h
je near ptr loc_5a09f8
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_5a0900
lea edx, [ebx + 4]
loc_5a0900:
test esi, esi
lea eax, [esi + 030h]
jne short loc_5a090a
lea eax, [edi + 4]
loc_5a090a:
test ecx, ecx
fld dword ptr [edx]
fsub dword ptr [eax]
fstp dword ptr [esp + 014h]
je short loc_5a091b
add ecx, 030h
jmp short loc_5a091e
loc_5a091b:
lea ecx, [ebx + 4]
loc_5a091e:
test esi, esi
lea eax, [esi + 030h]
jne short loc_5a0928
lea eax, [edi + 4]
loc_5a0928:
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
mov eax, dword ptr [esp + 014h]
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
push edx
push eax
call near ptr _ZN8CGeneral11GetATanOfXYEff
fst dword ptr [esp + 020h]
fsub dword ptr [esp + 018h]
add esp, 8
fcom dword ptr ds:[_Pi]
fst dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_5a0977
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5a0960:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_5a0960
fst dword ptr [esp + 0Ch]
loc_5a0977:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_5a09a7
jmp short loc_5a0990
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5a0990:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_5a0990
fst dword ptr [esp + 0Ch]
loc_5a09a7:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[g_blendDistInv_]
fstp dword ptr [esp + 014h]
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_5a09c8
fchs
loc_5a09c8:
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_5a09f0
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5a09ea
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 014h]
jmp short loc_5a0a0a
loc_5a09ea:
fld dword ptr [esp + 014h]
jmp short loc_5a0a06
loc_5a09f0:
fstp st(0)
fld dword ptr [esp + 018h]
jmp short loc_5a0a0a
loc_5a09f8:
xor ebx, ebx
loc_5a09fa:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b4c]
loc_5a0a06:
fadd dword ptr [esp + 010h]
loc_5a0a0a:
fsub dword ptr ds:[unk_858fe4]
push ecx
mov ecx, dword ptr [edi + 014h]
fstp dword ptr [esp]
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
mov eax, dword ptr [edi + 018h]
test eax, eax
je short loc_5a0a40
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [edi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_5a0a38
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_5a0a40
loc_5a0a38:
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_5a0a40:
mov ecx, edi
call near ptr _ZN7CEntity13UpdateRwFrameEv
test ebx, ebx
je near ptr loc_5a0b43
mov eax, dword ptr [ebx + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_5a0a5c
lea ecx, [ebx + 4]
loc_5a0a5c:
mov esi, dword ptr [edi + 014h]
test esi, esi
lea eax, [esi + 030h]
jne short loc_5a0a69
lea eax, [edi + 4]
loc_5a0a69:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858bb0]
fnstsw ax
test ah, 5
jp near ptr loc_5a0b43
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_5a0aab
fchs
loc_5a0aab:
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jp near ptr loc_5a0b43
mov eax, 010624DD3h
mul dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
mov ecx, edx
mov eax, 010624DD3h
mul dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr ecx, 8
shr edx, 8
cmp edx, ecx
je short loc_5a0b43
lea edx, [esi + 020h]
push edx
lea eax, [esi + 010h]
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr CVector__Add
lea edx, [esp + 028h]
push edx
lea eax, [esp + 044h]
push esi
push eax
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 040000000h
mov dword ptr [esp + 03Ch], 040800000h
call near ptr _ZmlRK7CMatrixRK7CVector
add esp, 018h
push ebx
lea ecx, [esp + 02Ch]
push ecx
mov ecx, dword ptr [eax]
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
push 014h
push edi
mov dword ptr [edx + 8], eax
call near ptr _ZN15CProjectileInfo13AddProjectileEP7CEntity11eWeaponType7CVectorfPS3_S1_
add esp, 020h
loc_5a0b43:
pop edi
pop esi
pop ebx
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
