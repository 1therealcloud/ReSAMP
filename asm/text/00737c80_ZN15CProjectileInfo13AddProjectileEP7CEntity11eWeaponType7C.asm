.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CEntity__getModellingMatrix:near
extern CPlaceable__GetMatrix:near
extern CVector__Magnitude:near
extern _Pi:byte
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z12CrossProductRK7CVectorS1_:near
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable9SetMatrixERK7CMatrix:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN11CProjectileC2Ei:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZN12CAudioEngine17ReportWeaponEventEi11eWeaponTypeP9CPhysical:near
extern _ZN15CProjectileInfo15ms_apProjectileE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CRadar13SetEntityBlipE9eBlipTypeij12eBlipDisplayPc:near
extern _ZN6CRadar15ChangeBlipScaleEii:near
extern _ZN6CRadar16ChangeBlipColourEij:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrix7RotateZEf:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN7CObjectnwEj:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN9CColModel12AllocateDataEiiiiib:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_737c80:near
extern _miFlare:byte
extern aCodeprj:byte
extern aTeargasad:byte
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_fxMan:byte
extern gaProjectileInfo:byte
extern unk_858b8c:byte
extern unk_858cc4:byte
extern unk_858ee8:byte
extern unk_858f34:byte
extern unk_858fcc:byte
extern unk_8717ac:byte
extern unk_b6f081:byte
extern unk_b6f32c:byte
extern unk_b6f330:byte
extern unk_b6f334:byte
extern unk_b6f350:byte
extern unk_b6f354:byte
extern unk_b6f358:byte
extern unk_bb4bd0:byte
extern unk_c891ac:byte
extern unk_c891b0:byte
extern unk_c891b4:byte
extern unk_c891b8:byte
extern unk_c891bc:byte
extern unk_c891c8:byte
extern unk_c89638:byte
public _ZN15CProjectileInfo13AddProjectileEP7CEntity11eWeaponType7CVectorfPS3_S1_
public loc_737ced
public loc_737d1b
public loc_737d32
public loc_737d4b
public loc_737d52
public loc_737e02
public loc_737e30
public loc_737e47
public loc_737e5a
public loc_737e73
public loc_737e7a
public loc_737e9d
public loc_737f64
public loc_737f87
public loc_737fc3
public loc_737fdc
public loc_737fe3
public loc_738086
public loc_7380a5
public loc_7380bb
public loc_73810b
public loc_7381d3
public loc_738262
public loc_738273
public loc_7382cf
public loc_7382d9
public loc_738303
public loc_738320
public loc_738338
public def_737CE6
public loc_738380
public loc_738392
public loc_73839b
public loc_7383b5
public loc_7383ec
public loc_7383ee
public loc_738451
public loc_7384a0
public loc_7384bb
public loc_7384e6
public loc_738503
public loc_738515
public loc_738543
public loc_738545
public def_7383AE
public loc_738574
public loc_73858f
public loc_738616
public loc_73862f
public loc_738657
public loc_73865a
public loc_7386db
public loc_738706
public loc_738716
public loc_738787
public loc_738789
public loc_738792
public loc_7387bb
public jpt_737CE6
public loc_7387f0
public jpt_7383AE
public loc_738830
.text segment byte public use32 'CODE'
_ZN15CProjectileInfo13AddProjectileEP7CEntity11eWeaponType7CVectorfPS3_S1_:
push -1
push offset _eh_handler_737c80
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0A4h
push ebx
push ebp
push esi
xor esi, esi
push edi
mov dword ptr [esp + 07Ch], esi
mov dword ptr [esp + 080h], esi
mov edi, dword ptr [esp + 0C8h]
mov ebp, dword ptr [esp + 0C4h]
lea eax, [edi - 010h]
cmp eax, 02Ah
mov dword ptr [esp + 0BCh], esi
mov dword ptr [esp + 038h], 03F400000h
mov byte ptr [esp + 01Bh], 1
mov byte ptr [esp + 01Ah], 0
db 0Fh,087h,08Bh,06h,00h,00h ; ja 0x73836a
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x7387f0]
dd offset loc_7387f0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7387d4]
dd offset jpt_737CE6
loc_737ced:
fld dword ptr [esp + 0D8h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fcomp dword ptr ds:[fZero]
add ecx, 04E20h
mov dword ptr [esp + 034h], ecx
fnstsw ax
test ah, 044h
jp short loc_737d1b
mov dword ptr [esp + 010h], 0
jmp short loc_737d32
loc_737d1b:
fld dword ptr [esp + 0D8h]
fmul dword ptr ds:[unk_8717ac]
fadd dword ptr ds:[unk_858fcc]
fstp dword ptr [esp + 010h]
loc_737d32:
mov eax, dword ptr [ebp + 014h]
cmp eax, esi
je short loc_737d4b
fld dword ptr [eax + 014h]
fld dword ptr [eax + 010h]
fchs
fxch st(1)
fpatan
fstp dword ptr [esp + 014h]
jmp short loc_737d52
loc_737d4b:
mov edx, dword ptr [ebp + 010h]
mov dword ptr [esp + 014h], edx
loc_737d52:
push esi
push esi
push esi
lea ecx, [esp + 048h]
call near ptr _ZN7CMatrix12SetTranslateEfff
mov eax, dword ptr [esp + 014h]
push eax
lea ecx, [esp + 040h]
call near ptr _ZN7CMatrix7RotateZEf
fld dword ptr [esp + 06Ch]
fadd dword ptr [esp + 0CCh]
mov byte ptr [esp + 01Ah], 5
mov dword ptr [esp + 038h], 03F000000h
fstp dword ptr [esp + 06Ch]
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 0D0h]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 0D4h]
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 014h]
fsin
fld dword ptr [esp + 014h]
fcos
fmul dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 01Ch], ecx
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
fld dword ptr [esp + 0D8h]
mov dword ptr [esp + 020h], edx
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858ee8]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 024h], eax
jmp near ptr def_737CE6
loc_737e02:
fld dword ptr [esp + 0D8h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fcomp dword ptr ds:[fZero]
add ecx, 07D0h
mov dword ptr [esp + 034h], ecx
fnstsw ax
test ah, 044h
jp short loc_737e30
mov dword ptr [esp + 010h], 0
jmp short loc_737e47
loc_737e30:
fld dword ptr [esp + 0D8h]
fmul dword ptr ds:[unk_8717ac]
fadd dword ptr ds:[unk_858fcc]
fstp dword ptr [esp + 010h]
loc_737e47:
cmp edi, 027h
jne short loc_737e5a
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 010h]
loc_737e5a:
mov eax, dword ptr [ebp + 014h]
cmp eax, esi
je short loc_737e73
fld dword ptr [eax + 014h]
fld dword ptr [eax + 010h]
fchs
fxch st(1)
fpatan
fstp dword ptr [esp + 014h]
jmp short loc_737e7a
loc_737e73:
mov edx, dword ptr [ebp + 010h]
mov dword ptr [esp + 014h], edx
loc_737e7a:
mov al, byte ptr [ebp + 036h]
and al, 7
cmp al, 2
jne short loc_737e9d
fld dword ptr [esp + 014h]
push ecx
fadd dword ptr ds:[_Pi]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [esp + 018h]
add esp, 4
loc_737e9d:
push esi
push esi
push esi
lea ecx, [esp + 048h]
call near ptr _ZN7CMatrix12SetTranslateEfff
mov ecx, dword ptr [esp + 014h]
push ecx
lea ecx, [esp + 040h]
call near ptr _ZN7CMatrix7RotateZEf
fld dword ptr [esp + 06Ch]
cmp word ptr [ebp + 022h], 0195h
fadd dword ptr [esp + 0CCh]
fstp dword ptr [esp + 06Ch]
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 0D0h]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 0D4h]
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 014h]
fsin
fld dword ptr [esp + 014h]
fcos
fmul dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [esp + 01Ch], edx
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
fld dword ptr [esp + 0D8h]
mov dword ptr [esp + 020h], eax
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858ee8]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 024h], ecx
jne short loc_737f64
fld dword ptr [esp + 028h]
fadd dword ptr [ebp + 044h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fadd dword ptr [ebp + 048h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
fadd dword ptr [ebp + 04Ch]
fstp dword ptr [esp + 024h]
loc_737f64:
cmp edi, 027h
mov byte ptr [esp + 01Ah], 5
mov dword ptr [esp + 038h], 03F000000h
jne near ptr def_737CE6
mov dword ptr [esp + 038h], 03CF5C28Fh
jmp near ptr def_737CE6
loc_737f87:
fld dword ptr [esp + 0D8h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fmul dword ptr ds:[unk_8717ac]
add edx, 07D0h
mov dword ptr [esp + 034h], edx
fadd dword ptr ds:[unk_858fcc]
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_737fc3
mov dword ptr [esp + 010h], 03E4CCCCDh
loc_737fc3:
mov eax, dword ptr [ebp + 014h]
cmp eax, esi
je short loc_737fdc
fld dword ptr [eax + 014h]
fld dword ptr [eax + 010h]
fchs
fxch st(1)
fpatan
fstp dword ptr [esp + 014h]
jmp short loc_737fe3
loc_737fdc:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [esp + 014h], eax
loc_737fe3:
push esi
push esi
push esi
lea ecx, [esp + 048h]
call near ptr _ZN7CMatrix12SetTranslateEfff
mov ecx, dword ptr [esp + 014h]
push ecx
lea ecx, [esp + 040h]
call near ptr _ZN7CMatrix7RotateZEf
fld dword ptr [esp + 06Ch]
fadd dword ptr [esp + 0CCh]
fstp dword ptr [esp + 06Ch]
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 0D0h]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 0D4h]
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 014h]
fsin
fld dword ptr [esp + 014h]
fcos
fmul dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [esp + 01Ch], edx
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
fld dword ptr [esp + 0D8h]
mov dword ptr [esp + 020h], eax
fmul dword ptr ds:[unk_858cc4]
fadd dword ptr ds:[unk_858ee8]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 024h], ecx
jmp near ptr def_737CE6
loc_738086:
cmp edi, 013h
jne short loc_7380a5
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 0BB8h
mov dword ptr [esp + 034h], edx
mov dword ptr [esp + 010h], 03ECCCCCDh
jmp short loc_7380bb
loc_7380a5:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 02710h
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 010h], 03E4CCCCDh
loc_7380bb:
mov al, byte ptr [ebp + 036h]
and al, 7
cmp al, 2
jne short loc_73810b
mov ecx, ebp
call near ptr CPlaceable__GetMatrix
push eax
lea ecx, [esp + 040h]
call near ptr _ZN7CMatrixaSERKS_
mov ecx, dword ptr [esp + 0CCh]
mov edx, dword ptr [esp + 0D0h]
mov eax, dword ptr [esp + 0D4h]
mov dword ptr [esp + 06Ch], ecx
lea ecx, [ebp + 044h]
mov dword ptr [esp + 070h], edx
mov dword ptr [esp + 074h], eax
call near ptr CVector__Magnitude
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
jmp near ptr loc_738273
loc_73810b:
cmp al, 3
jne near ptr loc_7381d3
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_7381d3
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov edx, dword ptr [eax + unk_b6f32c]
mov ebx, dword ptr [eax + unk_b6f350]
lea ecx, [eax + unk_b6f32c]
mov dword ptr [esp + 04Ch], edx
lea edx, [eax + unk_b6f350]
mov dword ptr [esp + 05Ch], ebx
mov ebx, dword ptr [eax + unk_b6f330]
mov dword ptr [esp + 050h], ebx
mov ebx, dword ptr [eax + unk_b6f354]
push ecx
mov dword ptr [esp + 064h], ebx
mov ebx, dword ptr [eax + unk_b6f334]
mov eax, dword ptr [eax + unk_b6f358]
push edx
lea ecx, [esp + 0B0h]
push ecx
mov dword ptr [esp + 060h], ebx
mov dword ptr [esp + 070h], eax
call near ptr _Z12CrossProductRK7CVectorS1_
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esp + 034h]
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 03Ch], edx
mov dword ptr [esp + 048h], eax
mov eax, dword ptr [esp + 0D8h]
mov dword ptr [esp + 04Ch], ecx
mov ecx, dword ptr [esp + 0DCh]
mov dword ptr [esp + 050h], edx
mov edx, dword ptr [esp + 0E0h]
add esp, 0Ch
mov dword ptr [esp + 06Ch], eax
mov dword ptr [esp + 070h], ecx
mov dword ptr [esp + 074h], edx
jmp near ptr loc_738273
loc_7381d3:
mov eax, dword ptr [esp + 0DCh]
cmp eax, esi
je near ptr loc_738262
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 04Ch], ecx
mov ecx, ebp
mov dword ptr [esp + 050h], edx
mov dword ptr [esp + 054h], eax
call near ptr CPlaceable__GetMatrix
mov ecx, dword ptr [eax]
mov dword ptr [esp + 03Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 040h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 040h]
mov dword ptr [esp + 048h], eax
push edx
lea eax, [esp + 0A4h]
push eax
call near ptr _Z12CrossProductRK7CVectorS1_
mov ecx, dword ptr [eax]
mov dword ptr [esp + 068h], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esp + 0D8h]
mov dword ptr [esp + 06Ch], edx
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [esp + 0DCh]
mov dword ptr [esp + 070h], eax
mov eax, dword ptr [esp + 0E0h]
add esp, 0Ch
mov dword ptr [esp + 06Ch], ecx
mov dword ptr [esp + 070h], edx
mov dword ptr [esp + 074h], eax
jmp short loc_738273
loc_738262:
mov ecx, ebp
call near ptr CPlaceable__GetMatrix
push eax
lea ecx, [esp + 040h]
call near ptr _ZN7CMatrixaSERKS_
loc_738273:
mov ecx, dword ptr [esp + 010h]
lea edx, [esp + 084h]
push edx
lea eax, [esp + 040h]
mov dword ptr [esp + 08Ch], ecx
push eax
lea ecx, [esp + 098h]
push ecx
mov dword ptr [esp + 090h], 0
mov dword ptr [esp + 098h], 0
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], edx
mov byte ptr [esp + 01Bh], 0
jmp near ptr def_737CE6
loc_7382cf:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 01E8480h
loc_7382d9:
mov dword ptr [esp + 034h], eax
mov al, byte ptr [ebp + 036h]
and al, 7
cmp al, 1
jbe short loc_738320
cmp al, 5
jae short loc_738320
lea ecx, [ebp + 044h]
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 024h], ecx
jmp short loc_738338
loc_738303:
movzx edx, word ptr ds:[_miFlare]
push esi
push edx
call near ptr _ZN10CStreaming12RequestModelEii
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 8
add eax, 02710h
jmp short loc_7382d9
loc_738320:
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 020h], 0
loc_738338:
mov ecx, ebp
call near ptr CPlaceable__GetMatrix
lea ecx, [esp + 03Ch]
push eax
call near ptr _ZN7CMatrixaSERKS_
mov edx, dword ptr [esp + 0CCh]
mov eax, dword ptr [esp + 0D0h]
mov ecx, dword ptr [esp + 0D4h]
mov dword ptr [esp + 06Ch], edx
mov dword ptr [esp + 070h], eax
mov dword ptr [esp + 074h], ecx
def_737CE6:
mov al, byte ptr ds:[unk_c891b8]
xor ebx, ebx
test al, al
je short loc_73839b
mov eax, offset unk_c891b8
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_738380:
cmp eax, offset unk_c89638
jge short loc_738392
mov cl, byte ptr [eax + 024h]
add eax, 024h
inc ebx
test cl, cl
jne short loc_738380
loc_738392:
cmp ebx, 020h
db 0Fh,084h,0D9h,01h,00h,00h ; je 0x738574
loc_73839b:
lea eax, [edi - 010h]
cmp eax, 02Ah
db 0Fh,087h,0BBh,01h,00h,00h ; ja 0x738562
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x738830]
dd offset loc_738830
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x73881c]
dd offset jpt_7383AE
loc_7383b5:
push 017Ch
call near ptr _ZN7CObjectnwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
test esi, esi
mov byte ptr [esp + 0BCh], 1
je short loc_7383ec
push 1
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 0Ch]
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN11CProjectileC2Ei
jmp short loc_7383ee
loc_7383ec:
xor eax, eax
loc_7383ee:
test eax, eax
mov byte ptr [esp + 0BCh], 0
mov dword ptr [ebx*4 + _ZN15CProjectileInfo15ms_apProjectileE], eax
je near ptr def_7383AE
movsx eax, word ptr [eax + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov esi, dword ptr [eax + 014h]
mov edi, dword ptr [esi + 02Ch]
test edi, edi
jne short loc_738451
push edi
push edi
push edi
push edi
push edi
push 1
mov ecx, esi
call near ptr _ZN9CColModel12AllocateDataEiiiiib
fld dword ptr [esi + 024h]
mov eax, dword ptr [esi + 02Ch]
fmul dword ptr ds:[unk_858f34]
push 0FFh
push edi
push 038h
lea ecx, [esi + 018h]
push ecx
push ecx
mov ecx, dword ptr [eax + 8]
fstp dword ptr [esp]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
jmp near ptr def_7383AE
loc_738451:
cmp word ptr [edi], 0
jne near ptr def_7383AE
mov eax, dword ptr [edi + 8]
test eax, eax
jne near ptr def_7383AE
push 0
push 014h
mov word ptr [edi], 1
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
push 0FFh
push 0
mov dword ptr [edi + 8], eax
fld dword ptr [esi + 024h]
fmul dword ptr ds:[unk_858f34]
push 038h
lea edx, [esi + 018h]
push edx
push ecx
mov ecx, eax
fstp dword ptr [esp]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
jmp near ptr def_7383AE
loc_7384a0:
push 017Ch
call near ptr _ZN7CObjectnwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
mov byte ptr [esp + 0BCh], 2
loc_7384bb:
test esi, esi
je short loc_738503
push 1
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 0Ch]
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN11CProjectileC2Ei
mov byte ptr [esp + 0BCh], 0
mov dword ptr [ebx*4 + _ZN15CProjectileInfo15ms_apProjectileE], eax
jmp short def_7383AE
loc_7384e6:
push 017Ch
call near ptr _ZN7CObjectnwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
mov byte ptr [esp + 0BCh], 3
jmp short loc_7384bb
loc_738503:
xor eax, eax
mov byte ptr [esp + 0BCh], al
mov dword ptr [ebx*4 + _ZN15CProjectileInfo15ms_apProjectileE], eax
jmp short def_7383AE
loc_738515:
push 017Ch
call near ptr _ZN7CObjectnwEj
add esp, 4
mov dword ptr [esp + 014h], eax
cmp eax, esi
mov byte ptr [esp + 0BCh], 4
je short loc_738543
movzx ecx, word ptr ds:[_miFlare]
push ecx
mov ecx, eax
call near ptr _ZN11CProjectileC2Ei
jmp short loc_738545
loc_738543:
xor eax, eax
loc_738545:
cmp eax, esi
mov byte ptr [esp + 0BCh], 0
mov dword ptr [ebx*4 + _ZN15CProjectileInfo15ms_apProjectileE], eax
je short def_7383AE
mov dword ptr [eax + 098h], 03F666666h
def_7383AE:
mov eax, dword ptr [ebx*4 + _ZN15CProjectileInfo15ms_apProjectileE]
test eax, eax
lea edi, [ebx*4 + _ZN15CProjectileInfo15ms_apProjectileE]
jne short loc_73858f
loc_738574:
lea ecx, [esp + 03Ch]
mov dword ptr [esp + 0BCh], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
xor al, al
jmp near ptr loc_7387bb
loc_73858f:
mov edx, dword ptr [esp + 0C8h]
lea esi, [ebx + ebx*8]
shl esi, 2
lea eax, [esi + unk_c891ac]
push eax
mov ecx, ebp
mov dword ptr [esi + gaProjectileInfo], edx
mov dword ptr [eax], ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [edi]
lea eax, [esp + 03Ch]
push eax
call near ptr _ZN10CPlaceable9SetMatrixERK7CMatrix
mov eax, dword ptr [edi]
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 020h]
add eax, 044h
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 4], edx
movzx edx, byte ptr [esp + 01Bh]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 040h]
shl edx, 1
xor edx, ecx
and edx, 2
xor ecx, edx
mov edx, dword ptr [esp + 038h]
mov dword ptr [eax + 040h], ecx
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [edi]
mov dword ptr [esi + unk_c891b4], eax
cmp byte ptr [esp + 01Ah], 5
mov dword ptr [ecx + 09Ch], edx
jne short loc_738616
mov eax, dword ptr [edi]
mov dword ptr [eax + 0160h], offset unk_bb4bd0
loc_738616:
mov ecx, dword ptr [esp + 0E0h]
test ecx, ecx
lea eax, [esi + unk_c891b0]
mov dword ptr [eax], ecx
je short loc_73862f
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_73862f:
mov ecx, dword ptr [edi]
push ecx
mov byte ptr [esi + unk_c891b8], 1
call near ptr _ZN6CWorld3AddEP7CEntity
mov ecx, dword ptr [edi]
add esp, 4
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_738657
add eax, 030h
jmp short loc_73865a
loc_738657:
lea eax, [ecx + 4]
loc_73865a:
mov ebx, dword ptr [eax]
lea edx, [esi + unk_c891bc]
mov dword ptr [edx], ebx
mov ebx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ebx
mov ebx, dword ptr [esp + 0C8h]
cmp ebx, 013h
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
je short loc_7386db
cmp ebx, 014h
je short loc_7386db
cmp ebx, 011h
jne short loc_7386db
mov dword ptr [esp + 084h], 0
mov dword ptr [esp + 088h], 0
mov dword ptr [esp + 08Ch], 0
call near ptr CEntity__getModellingMatrix
test eax, eax
je short loc_7386db
push 0
push eax
lea ecx, [esp + 08Ch]
push ecx
push offset aTeargasad
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
mov dword ptr [esi + unk_c891c8], eax
je short loc_7386db
mov ecx, eax
call near ptr _ZN10FxSystem_c4PlayEv
loc_7386db:
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 040h]
or ecx, 010000000h
test ebp, ebp
mov dword ptr [eax + 0128h], ebp
mov dword ptr [eax + 040h], ecx
je short loc_738716
xor eax, eax
mov al, byte ptr [ebp + 036h]
and eax, 7
sub eax, 2
je short loc_738706
dec eax
je short loc_738706
dec eax
jne short loc_738716
loc_738706:
mov eax, dword ptr [ebp + 0128h]
test eax, eax
jne short loc_738716
mov dword ptr [ebp + 0128h], ebp
loc_738716:
cmp ebx, 014h
jne short loc_738792
mov esi, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov edx, dword ptr [esi]
mov ecx, dword ptr [edi]
sub ecx, edx
mov eax, 013E22CBDh
imul ecx
mov ecx, dword ptr [esi + 4]
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [ecx + edx*1]
push offset aCodeprj
push 2
shl edx, 8
push 0FF0000FFh
add eax, edx
push eax
push 3
call near ptr _ZN6CRadar13SetEntityBlipE9eBlipTypeij12eBlipDisplayPc
mov esi, eax
push 1
push esi
call near ptr _ZN6CRadar15ChangeBlipScaleEii
push -1
call near ptr _Z13FindPlayerPedi
add esp, 020h
cmp ebp, eax
je short loc_738787
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp ebp, eax
je short loc_738787
push 0FF0000FFh
jmp short loc_738789
loc_738787:
push -1
loc_738789:
push esi
call near ptr _ZN6CRadar16ChangeBlipColourEij
add esp, 8
loc_738792:
mov ecx, dword ptr [edi]
push ecx
push ebx
push 094h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine17ReportWeaponEventEi11eWeaponTypeP9CPhysical
lea ecx, [esp + 03Ch]
mov dword ptr [esp + 0BCh], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov al, 1
loc_7387bb:
mov ecx, dword ptr [esp + 0B4h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0B0h
ret
jpt_737CE6:
dd offset loc_737e02
dd offset loc_737ced
dd offset loc_737f87
dd offset loc_738086
dd offset loc_7382cf
dd offset loc_738303
dd offset def_737CE6
loc_7387f0:
db 00h,01h,02h,03h,03h,04h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,00h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,05h,090h
jpt_7383AE:
dd offset loc_7383b5
dd offset loc_7384a0
dd offset loc_7384e6
dd offset loc_738515
dd offset def_7383AE
loc_738830:
db 00h,00h,00h,01h,01h,02h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,00h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,03h,090h,090h,090h,090h,090h
.text ends
end
