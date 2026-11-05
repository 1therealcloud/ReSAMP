.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__getTopVector:near
extern TheCamera:byte
extern _Pi:byte
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CCullZones12PlayerNoRainEv:near
extern _ZN10CCullZones9CamNoRainEv:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile17UpdateWheelMatrixEii:near
extern _ZN11CAutomobile19ProcessSwingingDoorEi6eDoors:near
extern _ZN12CPointLights8AddLightEh7CVectorS0_ffffhbP7CEntity:near
extern _ZN14CBouncingPanel12ProcessPanelEP8CVehicleP7RwFrame7CVectorS4_ff:near
extern _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi:near
extern _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb:near
extern _ZN5CDoor7ProcessEP8CVehicleR7CVectorS3_S3_:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrix16SetTranslateOnlyEfff:near
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrix7RotateXEf:near
extern _ZN7CMatrix9SetRotateEfff:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb:near
extern _ZN8CShadows21StoreShadowForVehicleEP8CVehicle12VEH_SHD_TYPE:near
extern _ZN8CVehicle15DoVehicleLightsER7CMatrixj:near
extern _ZN8CVehicle19AddExhaustParticlesEv:near
extern _ZN8CVehicle20ProcessWheelRotationE11tWheelStateRK7CVectorS3_f:near
extern _ZN8CVehicle20SetComponentRotationEP7RwFrameifb:near
extern _ZN8CVehicle23AddSingleWheelParticlesE11tWheelStatejffP9CColPointP7CVectorfijPbj:near
extern _ZN8CVehicle23AddWaterSplashParticlesEv:near
extern _ZN8CVehicle23SetTransmissionRotationEP7RwFrameff7CVectorb:near
extern _ZN8CVehicle26AddDamagedVehicleParticlesEv:near
extern _ZN8CVehicle9PreRenderEv:near
extern _ZN8CWeather4RainE:byte
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern _ZNK14CDamageManager14GetWheelStatusEi:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __CIasin:near
extern __CIpow:near
extern __ftol2:near
extern _eh_handler_6aab50:near
extern _twoPi:byte
extern fMinusOne:byte
extern fOne:byte
extern fTrainPlaneLODDistance:byte
extern fZero:byte
extern g_blendDist_:byte
extern sub_50aed0:near
extern unk_85862c:byte
extern unk_858b1c:byte
extern unk_858b38:byte
extern unk_858b3c:byte
extern unk_858b4c:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c54:byte
extern unk_858c58:byte
extern unk_858ce8:byte
extern unk_858f34:byte
extern unk_859040:byte
extern unk_87100c:byte
extern unk_871010:byte
extern unk_871014:byte
extern unk_871050:byte
extern unk_871054:byte
extern unk_871250:byte
extern unk_8d313c:byte
extern unk_8d3144:byte
extern unk_8d3148:byte
extern unk_8d314c:byte
extern unk_8d31d8:byte
extern unk_8d31e8:byte
extern unk_8d31ec:byte
extern unk_8d31f0:byte
extern unk_8d31fc:byte
extern unk_969152:byte
extern unk_a9b910:byte
extern unk_b6f118:byte
extern unk_b7c4e4:byte
extern unk_c1bff0:byte
public _ZN11CAutomobile9PreRenderEv
public loc_6aab89
public loc_6aac08
public loc_6aac28
public loc_6aac3a
public loc_6aac8d
public loc_6aacad
public loc_6aacbf
public loc_6aad12
public loc_6aad32
public loc_6aad44
public loc_6aad97
public loc_6aadb7
public loc_6aadc9
public loc_6aadcf
public loc_6ab06e
public loc_6ab088
public loc_6ab0a4
public loc_6ab0a9
public loc_6ab0c1
public loc_6ab0cc
public loc_6ab0d9
public loc_6ab0e3
public loc_6ab0ed
public loc_6ab0fe
public loc_6ab106
public loc_6ab154
public loc_6ab179
public loc_6ab186
public loc_6ab219
public loc_6ab226
public loc_6ab2bc
public loc_6ab304
public loc_6ab349
public loc_6ab374
public loc_6ab3a6
public loc_6ab410
public loc_6ab47a
public loc_6ab4e4
public loc_6ab54e
public loc_6ab5b5
public loc_6ab5be
public loc_6ab5c6
public loc_6ab5f9
public loc_6ab63c
public loc_6ab659
public loc_6ab69c
public loc_6ab6bd
public loc_6ab6fe
public loc_6ab715
public loc_6ab722
public loc_6ab8e0
public loc_6aba09
public loc_6aba5e
public loc_6aba68
public loc_6aba84
public loc_6abaa3
public loc_6abac0
public loc_6abbb3
public def_6AB36D
public loc_6abcb1
public loc_6abcb3
public loc_6abcbe
public loc_6abcdd
public loc_6abcf3
public loc_6abcf4
public loc_6abcfd
public loc_6abd47
public loc_6abd63
public loc_6abe0f
public loc_6abe40
public loc_6abe83
public loc_6abea0
public loc_6abecb
public loc_6abed7
public loc_6abeda
public loc_6abf68
public loc_6abf76
public loc_6abfa6
public loc_6abfd5
public loc_6ac011
public loc_6ac025
public loc_6ac080
public loc_6ac0dc
public loc_6ac0f7
public loc_6ac1f0
public loc_6ac232
public loc_6ac2d3
public loc_6ac2d9
public loc_6ac328
public loc_6ac3a9
public loc_6ac40c
public loc_6ac43b
public loc_6ac4d9
public loc_6ac507
public loc_6ac662
public loc_6ac6d9
public loc_6ac71c
public loc_6ac7ab
public loc_6ac7da
public loc_6ac82f
public loc_6ac85a
public loc_6ac870
public loc_6ac9d4
public loc_6ac9ef
public loc_6ac9f1
public loc_6aca37
public loc_6aca8d
public loc_6acaae
public loc_6acade
public loc_6acaf2
public loc_6acb6e
public loc_6acba6
public loc_6acbac
public loc_6acbbf
public loc_6acbc0
public loc_6acbc7
public loc_6acbf9
public loc_6acc8b
public jpt_6AB36D
public loc_6accd0
public jpt_6AB39F
public loc_6acdac
.text segment byte public use32 'CODE'
_ZN11CAutomobile9PreRenderEv:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_6aab50
push eax
mov dword ptr fs:[0], esp
sub esp, 0178h
push ebx
push ebp
push esi
push edi
mov esi, ecx
call near ptr _ZN8CVehicle9PreRenderEv
mov al, byte ptr ds:[unk_969152]
test al, al
je short loc_6aab89
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 0114h]
loc_6aab89:
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov edi, dword ptr [eax + 02Ch]
test byte ptr [esi + 042Bh], 1
mov dword ptr [esp + 070h], edi
je near ptr loc_6aadcf
cmp dword ptr [esi + 0594h], 1
je near ptr loc_6aadcf
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0D0h]
fld dword ptr [esi + 0878h]
fdiv dword ptr [esi + 0888h]
mov eax, dword ptr [edi + 010h]
fsubr dword ptr ds:[fOne]
fld dword ptr [esi + 07D4h]
fsub st(0), st(1)
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fdivp st(1), st(0)
fstp dword ptr [esp + 03Ch]
fstp st(0)
fld dword ptr [eax + 8]
fld dword ptr [esp + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6aac08
fld dword ptr [esp + 03Ch]
fmul dword ptr [esi + 0878h]
fsubp st(1), st(0)
loc_6aac08:
fld dword ptr [esi + 07D4h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6aac28
fcom dword ptr [esi + 0838h]
fnstsw ax
test ah, 041h
je short loc_6aac3a
loc_6aac28:
fsub dword ptr [esi + 0838h]
fmul dword ptr ds:[unk_858f34]
fadd dword ptr [esi + 0838h]
loc_6aac3a:
fstp dword ptr [esi + 0838h]
mov ecx, dword ptr [edi + 010h]
fld dword ptr [esi + 087Ch]
fdiv dword ptr [esi + 088Ch]
fsubr dword ptr ds:[fOne]
fld dword ptr [esi + 07D8h]
fsub st(0), st(1)
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fdivp st(1), st(0)
fstp dword ptr [esp + 03Ch]
fstp st(0)
fld dword ptr [ecx + 028h]
fld dword ptr [esp + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6aac8d
fld dword ptr [esp + 03Ch]
fmul dword ptr [esi + 087Ch]
fsubp st(1), st(0)
loc_6aac8d:
fld dword ptr [esi + 07D8h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6aacad
fcom dword ptr [esi + 083Ch]
fnstsw ax
test ah, 041h
je short loc_6aacbf
loc_6aacad:
fsub dword ptr [esi + 083Ch]
fmul dword ptr ds:[unk_858f34]
fadd dword ptr [esi + 083Ch]
loc_6aacbf:
fstp dword ptr [esi + 083Ch]
mov edx, dword ptr [edi + 010h]
fld dword ptr [esi + 0880h]
fdiv dword ptr [esi + 0890h]
fsubr dword ptr ds:[fOne]
fld dword ptr [esi + 07DCh]
fsub st(0), st(1)
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fdivp st(1), st(0)
fstp dword ptr [esp + 03Ch]
fstp st(0)
fld dword ptr [edx + 048h]
fld dword ptr [esp + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6aad12
fld dword ptr [esp + 03Ch]
fmul dword ptr [esi + 0880h]
fsubp st(1), st(0)
loc_6aad12:
fld dword ptr [esi + 07DCh]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6aad32
fcom dword ptr [esi + 0840h]
fnstsw ax
test ah, 041h
je short loc_6aad44
loc_6aad32:
fsub dword ptr [esi + 0840h]
fmul dword ptr ds:[unk_858f34]
fadd dword ptr [esi + 0840h]
loc_6aad44:
fstp dword ptr [esi + 0840h]
mov eax, dword ptr [edi + 010h]
fld dword ptr [esi + 0884h]
fdiv dword ptr [esi + 0894h]
fsubr dword ptr ds:[fOne]
fld dword ptr [esi + 07E0h]
fsub st(0), st(1)
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fdivp st(1), st(0)
fstp dword ptr [esp + 03Ch]
fstp st(0)
fld dword ptr [eax + 068h]
fld dword ptr [esp + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6aad97
fld dword ptr [esp + 03Ch]
fmul dword ptr [esi + 0884h]
fsubp st(1), st(0)
loc_6aad97:
fld dword ptr [esi + 07E0h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6aadb7
fcom dword ptr [esi + 0844h]
fnstsw ax
test ah, 041h
je short loc_6aadc9
loc_6aadb7:
fsub dword ptr [esi + 0844h]
fmul dword ptr ds:[unk_858f34]
fadd dword ptr [esi + 0844h]
loc_6aadc9:
fstp dword ptr [esi + 0844h]
loc_6aadcf:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax + 010h]
mov ax, word ptr [esi + 022h]
db 066h,03Dh,0FEh,0FFh ; cmp ax, 0xfffe
faddp st(1), st(0)
fdiv dword ptr ds:[unk_c1bff0]
fstp dword ptr [esp + 050h]
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fsqrt
fstp dword ptr [esp + 040h]
je near ptr loc_6ab154
cmp ax, 021Bh
je near ptr loc_6ab154
cmp ax, 01B9h
je near ptr loc_6ab154
mov cl, byte ptr [esi + 036h]
and cl, 0F8h
cmp cl, 010h
jne near ptr loc_6ab06e
xor edi, edi
mov dword ptr [esp + 0150h], edi
mov dword ptr [esp + 0154h], edi
mov edx, dword ptr [esi + 0658h]
push edi
add edx, 010h
push edx
lea ecx, [esp + 0118h]
mov dword ptr [esp + 0198h], edi
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esi + 0844h]
mov ecx, dword ptr [esp + 0144h]
fmul dword ptr ds:[unk_858ce8]
mov eax, dword ptr [esp + 0140h]
mov edx, dword ptr [esp + 0148h]
mov dword ptr [esp + 058h], ecx
lea ecx, [esp + 054h]
mov dword ptr [esp + 054h], eax
mov eax, dword ptr [esi + 014h]
push ecx
mov dword ptr [esp + 060h], edx
fstp dword ptr [esp + 060h]
push eax
lea edx, [esp + 090h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
lea ebx, [esi + 07A8h]
mov dword ptr [ebx], ecx
mov dword ptr [ebx + 4], edx
mov dword ptr [ebx + 8], eax
mov eax, dword ptr [esi + 0664h]
add esp, 0Ch
push edi
add eax, 010h
push eax
lea ecx, [esp + 0118h]
mov byte ptr [esi + 07CBh], 0
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esi + 083Ch]
mov ecx, dword ptr [esp + 0140h]
fmul dword ptr ds:[unk_858ce8]
mov eax, dword ptr [esp + 0148h]
mov edx, dword ptr [esp + 0144h]
mov dword ptr [esp + 054h], ecx
mov dword ptr [esp + 05Ch], eax
fstp dword ptr [esp + 05Ch]
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 054h]
push ecx
mov dword ptr [esp + 05Ch], edx
push eax
lea edx, [esp + 090h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
lea ebx, [esi + 0750h]
mov dword ptr [ebx], ecx
mov dword ptr [ebx + 4], edx
mov dword ptr [ebx + 8], eax
mov eax, dword ptr [esi + 0650h]
add esp, 0Ch
push edi
add eax, 010h
push eax
lea ecx, [esp + 0118h]
mov byte ptr [esi + 0773h], 0
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esi + 0840h]
mov ecx, dword ptr [esp + 0140h]
fmul dword ptr ds:[unk_858ce8]
mov edx, dword ptr [esp + 0144h]
mov eax, dword ptr [esp + 0148h]
mov dword ptr [esp + 054h], ecx
mov dword ptr [esp + 058h], edx
mov dword ptr [esp + 05Ch], eax
mov eax, dword ptr [esi + 014h]
fstp dword ptr [esp + 05Ch]
lea ecx, [esp + 054h]
push ecx
push eax
lea edx, [esp + 090h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
lea ebx, [esi + 077Ch]
mov dword ptr [ebx], ecx
mov dword ptr [ebx + 4], edx
mov dword ptr [ebx + 8], eax
mov eax, dword ptr [esi + 065Ch]
add esp, 0Ch
push edi
add eax, 010h
push eax
lea ecx, [esp + 0118h]
mov byte ptr [esi + 079Fh], 0
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esi + 0838h]
mov ecx, dword ptr [esp + 0140h]
fmul dword ptr ds:[unk_858ce8]
mov eax, dword ptr [esp + 0148h]
mov edx, dword ptr [esp + 0144h]
mov dword ptr [esp + 054h], ecx
mov dword ptr [esp + 05Ch], eax
fstp dword ptr [esp + 05Ch]
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 054h]
push ecx
mov dword ptr [esp + 05Ch], edx
push eax
lea edx, [esp + 090h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
lea edi, [esi + 0724h]
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], edx
add esp, 0Ch
lea ecx, [esp + 0110h]
mov dword ptr [edi + 8], eax
mov byte ptr [esi + 0747h], 0
mov dword ptr [esp + 0190h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_6ab06e:
mov al, byte ptr [esi + 036h]
shr al, 3
cmp al, 3
je short loc_6ab088
test al, al
je short loc_6ab088
cmp al, 1
je short loc_6ab088
cmp al, 2
jne near ptr loc_6ab154
loc_6ab088:
mov ecx, dword ptr [esi + 096Ch]
mov eax, 2
cmp ecx, eax
mov byte ptr [esp + 013h], 0
je short loc_6ab0a4
cmp dword ptr [esi + 0974h], eax
jne short loc_6ab0a9
loc_6ab0a4:
mov byte ptr [esp + 013h], 1
loc_6ab0a9:
lea eax, [esi + 0820h]
xor edi, edi
mov dword ptr [esp + 038h], eax
lea ebx, [esi + 07E4h]
lea ebp, [esi + 0724h]
loc_6ab0c1:
xor eax, eax
test edi, edi
je short loc_6ab0cc
cmp edi, 2
jne short loc_6ab0d9
loc_6ab0cc:
mov cl, byte ptr [esp + 013h]
test cl, cl
jne short loc_6ab0d9
mov eax, 4
loc_6ab0d9:
mov ecx, dword ptr [esp + 038h]
cmp byte ptr [ecx], 0
je short loc_6ab0e3
inc eax
loc_6ab0e3:
mov dl, byte ptr [ecx + 4]
test dl, dl
je short loc_6ab0ed
add eax, 2
loc_6ab0ed:
test edi, edi
je short loc_6ab0fe
cmp edi, 1
mov dword ptr [esp + 060h], 03F800000h
jne short loc_6ab106
loc_6ab0fe:
mov dword ptr [esp + 060h], 0BF800000h
loc_6ab106:
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [ebx + 02Ch]
push eax
mov eax, dword ptr [esp + 064h]
push ecx
mov ecx, dword ptr [esp + 048h]
push edx
mov edx, dword ptr [ebx]
push edi
push eax
push ebp
push ebp
push ecx
push edx
push edi
lea ecx, [esi + 05A0h]
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
push eax
mov eax, dword ptr [ebx + 0184h]
push eax
mov ecx, esi
call near ptr _ZN8CVehicle23AddSingleWheelParticlesE11tWheelStatejffP9CColPointP7CVectorfijPbj
mov edx, dword ptr [esp + 038h]
inc edi
add ebx, 4
inc edx
add ebp, 02Ch
cmp edi, 4
mov dword ptr [esp + 038h], edx
jl near ptr loc_6ab0c1
loc_6ab154:
mov eax, dword ptr [esi + 0654h]
test eax, eax
je near ptr loc_6ab2bc
mov al, byte ptr [esi + 0821h]
lea edx, [esi + 0821h]
xor ecx, ecx
test al, al
je short loc_6ab179
mov ecx, 1
loc_6ab179:
mov al, byte ptr [esi + 0825h]
test al, al
je short loc_6ab186
add ecx, 2
loc_6ab186:
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 018h]
mov ebx, dword ptr [esp + 040h]
db 0DCh,0C0h ; fadd st(0), st(0)
push ecx
fld dword ptr [eax + 014h]
mov ecx, dword ptr [esi + 0814h]
db 0DCh,0C0h ; fadd st(0), st(0)
push edx
push ecx
push 5
fstp dword ptr [esp + 028h]
push 03F800000h
fld dword ptr [eax + 010h]
lea eax, [esi + 0750h]
db 0DCh,0C0h ; fadd st(0), st(0)
lea edx, [esp + 058h]
push edx
push eax
fstp dword ptr [esp + 048h]
push ebx
lea edi, [esi + 05A0h]
fadd dword ptr [eax + 8]
mov ecx, edi
fld dword ptr [esp + 038h]
fadd dword ptr [eax + 4]
fld dword ptr [esp + 04Ch]
fadd dword ptr [eax]
mov eax, dword ptr [esi + 07E8h]
push eax
push 1
fstp dword ptr [esp + 06Ch]
fstp dword ptr [esp + 070h]
fstp dword ptr [esp + 074h]
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
mov ecx, dword ptr [esi + 096Ch]
push eax
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle23AddSingleWheelParticlesE11tWheelStatejffP9CColPointP7CVectorfijPbj
mov al, byte ptr [esi + 0823h]
lea ecx, [esi + 0823h]
xor edx, edx
test al, al
je short loc_6ab219
mov edx, 1
loc_6ab219:
mov al, byte ptr [esi + 0827h]
test al, al
je short loc_6ab226
add edx, 2
loc_6ab226:
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 018h]
push edx
mov edx, dword ptr [esi + 081Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [eax + 014h]
push ecx
db 0DCh,0C0h ; fadd st(0), st(0)
push edx
mov edx, dword ptr [esi + 07F0h]
push 6
fstp dword ptr [esp + 028h]
push 03F800000h
fld dword ptr [eax + 010h]
lea eax, [esi + 07A8h]
db 0DCh,0C0h ; fadd st(0), st(0)
lea ecx, [esp + 058h]
push ecx
push eax
fstp dword ptr [esp + 048h]
push ebx
push edx
fadd dword ptr [eax + 8]
push 3
fld dword ptr [esp + 040h]
mov ecx, edi
fadd dword ptr [eax + 4]
fld dword ptr [esp + 054h]
fadd dword ptr [eax]
fstp dword ptr [esp + 07Ch]
mov ebp, dword ptr [esp + 07Ch]
mov dword ptr [esp + 06Ch], ebp
fstp dword ptr [esp + 080h]
mov ebp, dword ptr [esp + 080h]
mov dword ptr [esp + 070h], ebp
fstp dword ptr [esp + 084h]
mov ebp, dword ptr [esp + 084h]
mov dword ptr [esp + 074h], ebp
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
push eax
mov eax, dword ptr [esi + 0974h]
push eax
mov ecx, esi
call near ptr _ZN8CVehicle23AddSingleWheelParticlesE11tWheelStatejffP9CColPointP7CVectorfijPbj
loc_6ab2bc:
call near ptr _ZN10CCullZones9CamNoRainEv
test al, al
jne short loc_6ab304
call near ptr _ZN10CCullZones12PlayerNoRainEv
test al, al
jne short loc_6ab304
fld dword ptr [esp + 050h]
fabs
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 5
jp short loc_6ab304
fld dword ptr ds:[_ZN8CWeather4RainE]
fcomp dword ptr ds:[unk_858b38]
fnstsw ax
test ah, 041h
jne short loc_6ab304
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne short loc_6ab304
mov ecx, esi
call near ptr _ZN8CVehicle23AddWaterSplashParticlesEv
loc_6ab304:
test byte ptr [esi + 0428h], 010h
je short loc_6ab349
mov ecx, dword ptr [esi + 0384h]
mov eax, dword ptr [ecx + 0CCh]
test ah, 010h
jne short loc_6ab349
fld dword ptr [esp + 050h]
fcomp dword ptr ds:[unk_871250]
fnstsw ax
test ah, 5
jp short loc_6ab349
test byte ptr [esi + 042Bh], 040h
jne short loc_6ab349
mov al, byte ptr [esi + 042Eh]
test al, al
js short loc_6ab349
mov ecx, esi
call near ptr _ZN8CVehicle19AddExhaustParticlesEv
loc_6ab349:
mov ecx, esi
call near ptr _ZN8CVehicle26AddDamagedVehicleParticlesEv
movsx eax, word ptr [esi + 022h]
lea edi, [eax - 0197h]
cmp edi, 0C0h
db 0Fh,087h,0Bh,09h,00h,00h ; ja 0x6abc71
db 0Fh,0B6h,097h ; movzx edx, byte ptr [edi + 0x6accd0]
dd offset loc_6accd0
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x6accbc]
dd offset jpt_6AB36D
loc_6ab374:
mov al, byte ptr [esi + 042Dh]
test al, al
db 0Fh,089h,0EFh,08h,00h,00h ; jns 0x6abc71
db 0Fh,0B6h,0BFh ; movzx edi, byte ptr [edi + 0x6acdac]
dd offset loc_6acdac
xor cl, cl
xor dl, dl
xor al, al
mov byte ptr [esp + 03Ch], cl
mov byte ptr [esp + 040h], cl
mov byte ptr [esp + 038h], dl
mov byte ptr [esp + 050h], al
db 0FFh,024h,0BDh ; jmp dword ptr [edi*4 + 0x6acd94]
dd offset jpt_6AB39F
loc_6ab3a6:
mov dword ptr [esp + 054h], 03F333333h
mov eax, dword ptr [esp + 054h]
mov dword ptr [esp + 058h], 0BDCCCCCDh
mov ecx, dword ptr [esp + 058h]
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 05Ch], 03F99999Ah
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [esp + 048h], ecx
mov dword ptr [esp + 020h], 0BF333333h
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 04Ch], eax
mov dword ptr [esp + 024h], 0BDCCCCCDh
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 054h], ecx
mov dword ptr [esp + 028h], 03F99999Ah
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 058h], eax
mov dword ptr [esp + 05Ch], ecx
or al, 0FFh
or cl, 0FFh
jmp near ptr loc_6ab5be
loc_6ab410:
mov dword ptr [esp + 020h], 03F333333h
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 0BECCCCCDh
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 028h], 03F800000h
mov eax, dword ptr [esp + 028h]
mov dword ptr [esp + 048h], ecx
mov dword ptr [esp + 020h], 0BF333333h
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 04Ch], eax
mov dword ptr [esp + 024h], 0BECCCCCDh
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 054h], ecx
mov dword ptr [esp + 028h], 03F800000h
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 058h], eax
mov dword ptr [esp + 05Ch], ecx
or al, 0FFh
or cl, 0FFh
jmp near ptr loc_6ab5be
loc_6ab47a:
mov dword ptr [esp + 020h], 03F0CCCCDh
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 03F8CCCCDh
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 028h], 03FB33333h
mov eax, dword ptr [esp + 028h]
mov dword ptr [esp + 048h], ecx
mov dword ptr [esp + 020h], 0BF0CCCCDh
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 04Ch], eax
mov dword ptr [esp + 024h], 03F8CCCCDh
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 054h], ecx
mov dword ptr [esp + 028h], 03FB33333h
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 058h], eax
mov dword ptr [esp + 05Ch], ecx
or al, 0FFh
or cl, 0FFh
jmp near ptr loc_6ab5be
loc_6ab4e4:
mov dword ptr [esp + 020h], 03F19999Ah
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 03F666666h
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 028h], 03F99999Ah
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 044h], edx
mov dword ptr [esp + 048h], eax
mov dword ptr [esp + 04Ch], ecx
mov dword ptr [esp + 020h], 0BF19999Ah
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 03F666666h
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 028h], 03F99999Ah
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 054h], edx
mov dword ptr [esp + 058h], eax
mov dword ptr [esp + 05Ch], ecx
or al, 0FFh
or dl, 0FFh
or cl, 0FFh
jmp short loc_6ab5b5
loc_6ab54e:
mov dword ptr [esp + 020h], 03F666666h
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 0404CCCCDh
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 028h], 03FA66666h
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 044h], edx
mov dword ptr [esp + 048h], eax
mov dword ptr [esp + 04Ch], ecx
mov dword ptr [esp + 020h], 0BF666666h
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 0404CCCCDh
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 028h], 03FA66666h
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 054h], edx
mov dword ptr [esp + 058h], eax
mov dword ptr [esp + 05Ch], ecx
or al, 0FFh
or dl, 0FFh
xor cl, cl
loc_6ab5b5:
mov byte ptr [esp + 038h], dl
mov byte ptr [esp + 040h], 0FFh
loc_6ab5be:
mov byte ptr [esp + 050h], al
mov byte ptr [esp + 03Ch], cl
loc_6ab5c6:
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and edi, 03FFh
cmp edi, 0200h
jae short loc_6ab5f9
movzx ecx, al
mov eax, 02AAAAAABh
imul ecx
mov eax, edx
shr eax, 01Fh
mov ebx, edx
add ebx, eax
mov byte ptr [esp + 013h], 0
mov byte ptr [esp + 01Fh], 0
jmp short loc_6ab63c
loc_6ab5f9:
movzx edx, dl
mov eax, 02AAAAAABh
imul edx
mov eax, edx
shr eax, 01Fh
mov ebx, edx
movzx edx, byte ptr [esp + 040h]
add ebx, eax
mov eax, 02AAAAAABh
imul edx
mov ebp, edx
shr ebp, 01Fh
mov eax, edx
add eax, ebp
mov byte ptr [esp + 013h], al
movzx ecx, cl
mov eax, 02AAAAAABh
imul ecx
mov ecx, edx
shr ecx, 01Fh
mov eax, edx
add eax, ecx
mov byte ptr [esp + 01Fh], al
loc_6ab63c:
and edi, 01FFh
cmp edi, 064h
jae short loc_6ab69c
test edi, edi
mov dword ptr [esp + 014h], edi
fild dword ptr [esp + 014h]
jge short loc_6ab659
fadd dword ptr ds:[unk_858c54]
loc_6ab659:
movzx edx, bl
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858c58]
call near ptr __ftol2
mov bl, al
movzx eax, byte ptr [esp + 013h]
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858c58]
call near ptr __ftol2
movzx ecx, byte ptr [esp + 01Fh]
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
jmp short loc_6ab6fe
loc_6ab69c:
cmp edi, 019Ch
jbe short loc_6ab715
mov edx, 0200h
sub edx, edi
test edx, edx
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
jge short loc_6ab6bd
fadd dword ptr ds:[unk_858c54]
loc_6ab6bd:
movzx eax, bl
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858c58]
call near ptr __ftol2
movzx ecx, byte ptr [esp + 013h]
mov dword ptr [esp + 018h], ecx
mov bl, al
fild dword ptr [esp + 018h]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858c58]
call near ptr __ftol2
movzx edx, byte ptr [esp + 01Fh]
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
loc_6ab6fe:
fmul st(0), st(1)
mov byte ptr [esp + 013h], al
fmul dword ptr ds:[unk_858c58]
call near ptr __ftol2
fstp st(0)
mov byte ptr [esp + 01Fh], al
loc_6ab715:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6ab722
lea ecx, [esi + 4]
loc_6ab722:
fld dword ptr [eax + 028h]
mov edx, dword ptr [ecx]
db 0DCh,0C0h ; fadd st(0), st(0)
mov dword ptr [esp + 020h], edx
fld dword ptr [eax + 024h]
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
db 0DCh,0C0h ; fadd st(0), st(0)
mov dword ptr [esp + 024h], edx
movzx edx, byte ptr [esp + 01Fh]
fstp dword ptr [esp + 018h]
mov dword ptr [esp + 028h], ecx
fld dword ptr [eax + 020h]
movzx eax, byte ptr [esp + 013h]
db 0DCh,0C0h ; fadd st(0), st(0)
push 0
fstp dword ptr [esp + 08Ch]
push 1
push 0
fadd dword ptr [esp + 034h]
sub esp, 0Ch
fld dword ptr [esp + 03Ch]
movzx ecx, bl
fadd dword ptr [esp + 030h]
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 0A0h]
mov dword ptr [esp + 030h], edx
mov dword ptr [esp + 044h], 0
mov dword ptr [esp + 048h], 0
fstp dword ptr [esp + 038h]
mov dword ptr [esp + 04Ch], 0
fstp dword ptr [esp + 03Ch]
fstp dword ptr [esp + 040h]
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858b4c]
fstp dword ptr [esp + 8]
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858b4c]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b4c]
fstp dword ptr [esp]
push 041200000h
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 04Ch]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [ecx + 4], eax
push 0
mov dword ptr [ecx + 8], edx
call near ptr _ZN12CPointLights8AddLightEh7CVectorS0_ffffhbP7CEntity
movzx eax, byte ptr [esp + 088h]
mov dword ptr [esp + 050h], eax
add esp, 038h
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_b7c4e4]
fmul dword ptr ds:[unk_858b1c]
call near ptr __ftol2
fld dword ptr ds:[unk_b7c4e4]
fmul dword ptr ds:[fZero]
mov byte ptr [esp + 050h], al
call near ptr __ftol2
movzx ecx, byte ptr [esp + 038h]
mov dword ptr [esp + 018h], ecx
mov byte ptr [esp + 014h], al
mov byte ptr [esp + 074h], al
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_b7c4e4]
fmul dword ptr ds:[unk_858b1c]
call near ptr __ftol2
movzx edx, byte ptr [esp + 040h]
mov dword ptr [esp + 018h], edx
mov byte ptr [esp + 038h], al
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_b7c4e4]
fmul dword ptr ds:[unk_858b1c]
call near ptr __ftol2
mov byte ptr [esp + 040h], al
movzx eax, byte ptr [esp + 03Ch]
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_b7c4e4]
fmul dword ptr ds:[unk_858b1c]
call near ptr __ftol2
mov ebp, dword ptr [esp + 038h]
mov byte ptr [esp + 03Ch], al
mov dword ptr [esp + 060h], 0
xor ebx, ebx
lea edi, [esi + 015h]
mov dword ptr [esp + 018h], 4
jmp short loc_6ab8e0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6ab8e0:
fild dword ptr [esp + 060h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fld dword ptr ds:[unk_858b3c]
lea eax, [ebx + ecx*1]
shr eax, 8
fsub st(0), st(1)
and al, 3
fld dword ptr [esp + 05Ch]
movzx eax, al
sub eax, 0
fmul st(0), st(1)
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 058h]
fmul st(0), st(1)
fstp dword ptr [esp + 078h]
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 04Ch]
fmul st(0), st(2)
fld dword ptr [esp + 048h]
fmul st(0), st(3)
fstp dword ptr [esp + 0DCh]
fld dword ptr [esp + 044h]
fmul st(0), st(3)
fstp dword ptr [esp + 088h]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
fstp st(1)
fld dword ptr [esp + 0DCh]
fadd dword ptr [esp + 078h]
fstp dword ptr [esp + 078h]
fld dword ptr [esp + 088h]
fadd st(0), st(1)
fstp dword ptr [esp + 0E0h]
fstp st(0)
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_859040]
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_859040]
fld dword ptr [esp + 0E0h]
fmul dword ptr ds:[unk_859040]
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 0F8h], edx
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 0FCh], ecx
fstp dword ptr [esp + 034h]
mov edx, dword ptr [esp + 034h]
mov dword ptr [esp + 0100h], edx
je short loc_6aba09
sub eax, 2
jne near ptr loc_6aba68
push 1
fld dword ptr ds:[unk_b6f118]
push 0
fmul dword ptr ds:[fTrainPlaneLODDistance]
push 041700000h
push 0
push 03FC00000h
push 0
push 0
mov edx, dword ptr [esp + 05Ch]
push 0
push 0
push 0
push 0
push 0
push ecx
mov ecx, dword ptr [esp + 070h]
fstp dword ptr [esp]
push 03ECCCCCDh
lea eax, [esp + 0130h]
push eax
push 0FFh
push ecx
push edx
push ebp
jmp short loc_6aba5e
loc_6aba09:
push 1
fld dword ptr ds:[unk_b6f118]
push 0
fmul dword ptr ds:[fTrainPlaneLODDistance]
push 041700000h
push 0
push 03FC00000h
push 0
push 0
mov edx, dword ptr [esp + 030h]
push 0
push 0
push 0
push 0
push 0
push ecx
mov ecx, dword ptr [esp + 0A8h]
fstp dword ptr [esp]
push 03ECCCCCDh
lea eax, [esp + 0130h]
push eax
mov eax, dword ptr [esp + 08Ch]
push 0FFh
push ecx
push edx
push eax
loc_6aba5e:
push esi
push edi
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
add esp, 054h
loc_6aba68:
inc dword ptr [esp + 060h]
mov eax, dword ptr [esp + 018h]
add ebx, 040h
inc edi
dec eax
mov dword ptr [esp + 018h], eax
jne near ptr loc_6ab8e0
jmp near ptr def_6AB36D
loc_6aba84:
test byte ptr [esi + 0868h], 1
je near ptr def_6AB36D
mov dword ptr [esp + 024h], 0BECCCCCDh
mov dword ptr [esp + 028h], 03F733333h
jmp short loc_6abac0
loc_6abaa3:
test byte ptr [esi + 0868h], 1
je near ptr def_6AB36D
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 03F59999Ah
loc_6abac0:
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 020h]
push ecx
push eax
lea edx, [esp + 04Ch]
push edx
mov dword ptr [esp + 02Ch], 0
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr ds:[unk_b7c4e4]
fmul dword ptr ds:[unk_85862c]
add esp, 0Ch
call near ptr __ftol2
fld dword ptr ds:[unk_b6f118]
push 1
fmul dword ptr ds:[fTrainPlaneLODDistance]
push 0
push 041700000h
push 0
push 03FC00000h
push 0
push 0
push 0
push 0
push 1
push 0
push 1
push ecx
fstp dword ptr [esp]
push 03F4CCCCDh
lea ecx, [esp + 058h]
push ecx
push 0FFh
push 0
push eax
push eax
lea edx, [esi + 011h]
push esi
push edx
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
add esp, 054h
push 0
push 1
push 0
push 03D4CCCCDh
push 03DCCCCCDh
push 03DCCCCCDh
push 041200000h
sub esp, 0Ch
mov eax, esp
mov dword ptr [esp + 054h], 0
mov ecx, dword ptr [esp + 054h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 058h], 0
mov edx, dword ptr [esp + 058h]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 05Ch], 0
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 06Ch]
mov ecx, dword ptr [esp + 070h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 080h]
mov dword ptr [edx + 4], ecx
push 0
mov dword ptr [edx + 8], eax
call near ptr _ZN12CPointLights8AddLightEh7CVectorS0_ffffhbP7CEntity
add esp, 038h
jmp near ptr def_6AB36D
loc_6abbb3:
mov al, byte ptr [esi + 042Dh]
test al, al
jns near ptr def_6AB36D
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test ah, 1
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 03F99999Ah
mov dword ptr [esp + 034h], 03F000000h
je near ptr def_6AB36D
mov edi, dword ptr [esi + 014h]
lea ecx, [esp + 0104h]
push ecx
mov ecx, offset TheCamera
call near ptr CPlaceable__getTopVector
fld dword ptr [edi + 018h]
fmul dword ptr [eax + 8]
fld dword ptr [edi + 014h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [edi + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short def_6AB36D
push 1
fld dword ptr ds:[unk_b6f118]
push 0
fmul dword ptr ds:[fTrainPlaneLODDistance]
push 041700000h
push 0
push 03FC00000h
push 0
push 0
push 0
push 0
push 0
push 0
push 0
push ecx
fstp dword ptr [esp]
push 03ECCCCCDh
lea edx, [esp + 064h]
push edx
push 0FFh
push 0FFh
push 0
push 0
lea eax, [esi + 015h]
push esi
push eax
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
add esp, 054h
def_6AB36D:
mov ax, word ptr [esi + 022h]
cmp ax, 01B9h
je short loc_6abcbe
db 066h,03Dh,0FEh,0FFh ; cmp ax, 0xfffe
je short loc_6abcbe
cmp ax, 01B0h
je short loc_6abcbe
mov al, byte ptr [esi + 042Ch]
test al, al
js short loc_6abcbe
mov ecx, esi
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 3
je short loc_6abcbe
mov ax, word ptr [esi + 022h]
cmp ax, 0214h
je short loc_6abcb1
cmp ax, 01D7h
je short loc_6abcb1
push 3
jmp short loc_6abcb3
loc_6abcb1:
push 0
loc_6abcb3:
mov eax, dword ptr [esi + 014h]
mov ecx, esi
push eax
call near ptr _ZN8CVehicle15DoVehicleLightsER7CMatrixj
loc_6abcbe:
xor edi, edi
push edi
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
jne short loc_6abcdd
mov ecx, offset TheCamera
call near ptr sub_50aed0
test al, al
jne short loc_6abcfd
loc_6abcdd:
mov al, byte ptr [esi + 042Ch]
test al, al
jns short loc_6abcf3
cmp dword ptr [esi + 0594h], edi
je short loc_6abcf3
push 4
jmp short loc_6abcf4
loc_6abcf3:
push edi
loc_6abcf4:
push esi
call near ptr _ZN8CShadows21StoreShadowForVehicleEP8CVehicle12VEH_SHD_TYPE
add esp, 8
loc_6abcfd:
mov dword ptr [esp + 0D4h], edi
mov dword ptr [esp + 0D8h], edi
mov ax, word ptr [esi + 022h]
cmp ax, 01B0h
movsx ecx, ax
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 0190h], 1
mov dword ptr [esp + 038h], edx
jne short loc_6abd47
mov eax, dword ptr [esi + 094Ch]
mov ecx, dword ptr [esi + 0688h]
push 1
push eax
push 2
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
loc_6abd47:
mov edx, dword ptr [esi + 0384h]
test dword ptr [edx + 0CCh], 02000000h
mov byte ptr [esp + 013h], 0
je short loc_6abd63
mov byte ptr [esp + 013h], 1
loc_6abd63:
fld dword ptr [esi + 0494h]
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 0494h]
lea ecx, [esp + 02Ch]
fsin
push ecx
push eax
lea edx, [esp + 0F4h]
push edx
mov dword ptr [esp + 040h], 0
fstp dword ptr [esp + 020h]
fcos
fld dword ptr [esp + 020h]
fchs
fstp dword ptr [esp + 038h]
fstp dword ptr [esp + 03Ch]
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [esi + 014h]
lea eax, [ecx + 010h]
mov edx, dword ptr [eax]
mov dword ptr [esp + 088h], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 08Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 090h], eax
mov eax, dword ptr [esi + 038Ch]
add esp, 0Ch
test al, 020h
je short loc_6abe0f
fld dword ptr [esi + 0494h]
lea edx, [ecx + 010h]
mov eax, dword ptr [edx]
fsin
mov dword ptr [esp + 0ECh], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [esp + 0F0h], eax
mov eax, dword ptr [esi + 0494h]
mov dword ptr [esp + 014h], eax
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 0F4h], edx
fld dword ptr [esp + 014h]
fcos
fxch st(1)
jmp short loc_6abe40
loc_6abe0f:
test al, 040h
je short loc_6abe83
fld dword ptr [esi + 0498h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_6abe83
fld dword ptr [esi + 0498h]
fld dword ptr [esi + 0498h]
fsin
fstp dword ptr [esp + 014h]
fcos
fld dword ptr [esp + 014h]
fchs
loc_6abe40:
lea edx, [esp + 02Ch]
fstp dword ptr [esp + 02Ch]
push edx
lea eax, [esp + 0108h]
fstp dword ptr [esp + 034h]
push ecx
push eax
mov dword ptr [esp + 040h], 0
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 088h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 08Ch], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [esp + 084h], eax
loc_6abe83:
xor ebx, ebx
lea ebp, [esi + 0848h]
mov dword ptr [esp + 060h], ebp
lea edi, [esi + 0728h]
mov dword ptr [esp + 040h], ebx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6abea0:
fld dword ptr [ebp - 054h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6abfa6
mov al, byte ptr [esp + 013h]
test al, al
je short loc_6abecb
test bx, bx
je short loc_6abecb
cmp bx, 2
jne near ptr loc_6abfa6
loc_6abecb:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6abed7
add eax, 030h
jmp short loc_6abeda
loc_6abed7:
lea eax, [esi + 4]
loc_6abeda:
fld dword ptr [edi + 4]
mov ebp, dword ptr [esp + 040h]
fsub dword ptr [eax + 8]
lea ecx, [esp + ebp*1 + 0110h]
fld dword ptr [edi]
mov edx, ecx
fsub dword ptr [eax + 4]
sub esp, 0Ch
fld dword ptr [edi - 4]
fsub dword ptr [eax]
fstp dword ptr [esp + 050h]
mov eax, dword ptr [esp + 050h]
mov dword ptr [edx], eax
fstp dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 054h]
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 058h]
mov dword ptr [edx + 8], ecx
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 054h]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
lea ecx, [esp + 0110h]
push ecx
mov ecx, esi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
test bx, bx
lea ecx, [esp + ebp*1 + 0158h]
mov ebp, dword ptr [eax]
mov edx, ecx
mov dword ptr [edx], ebp
mov ebp, dword ptr [eax + 4]
mov dword ptr [edx + 4], ebp
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
je short loc_6abf68
cmp bx, 2
je short loc_6abf68
mov edx, dword ptr [esp + 038h]
fld dword ptr [edx + 044h]
lea eax, [esp + 07Ch]
jmp short loc_6abf76
loc_6abf68:
mov edx, dword ptr [esp + 038h]
fld dword ptr [edx + 040h]
lea eax, [esp + 0ECh]
loc_6abf76:
fmul dword ptr ds:[unk_858b8c]
mov ebp, dword ptr [esp + 060h]
push ecx
fstp dword ptr [esp]
push ecx
mov ecx, dword ptr [ebp + 0120h]
push eax
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle20ProcessWheelRotationE11tWheelStateRK7CVectorS3_f
fstp dword ptr [ebp]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [ebp]
fadd dword ptr [ebp - 020h]
fstp dword ptr [ebp - 020h]
loc_6abfa6:
mov ecx, dword ptr [esp + 040h]
inc ebx
add ebp, 4
add ecx, 0Ch
add edi, 02Ch
cmp bx, 4
mov dword ptr [esp + 060h], ebp
mov dword ptr [esp + 040h], ecx
jb near ptr loc_6abea0
xor edi, edi
cmp word ptr [esi + 022h], 01B0h
jne short loc_6abfd5
mov edi, 7
loc_6abfd5:
push edi
push 2
mov ecx, esi
call near ptr _ZN11CAutomobile17UpdateWheelMatrixEii
push edi
push 5
mov ecx, esi
call near ptr _ZN11CAutomobile17UpdateWheelMatrixEii
push edi
push 4
mov ecx, esi
call near ptr _ZN11CAutomobile17UpdateWheelMatrixEii
push edi
push 7
mov ecx, esi
call near ptr _ZN11CAutomobile17UpdateWheelMatrixEii
mov eax, dword ptr [esi + 0654h]
test eax, eax
je short loc_6ac011
push edi
push 3
mov ecx, esi
call near ptr _ZN11CAutomobile17UpdateWheelMatrixEii
loc_6ac011:
mov eax, dword ptr [esi + 0660h]
test eax, eax
je short loc_6ac025
push edi
push 6
mov ecx, esi
call near ptr _ZN11CAutomobile17UpdateWheelMatrixEii
loc_6ac025:
cmp word ptr [esi + 022h], 01B0h
je near ptr loc_6ac232
push 2
push 0Ah
mov ecx, esi
call near ptr _ZN11CAutomobile19ProcessSwingingDoorEi6eDoors
push 3
push 8
mov ecx, esi
call near ptr _ZN11CAutomobile19ProcessSwingingDoorEi6eDoors
push 4
push 0Bh
mov ecx, esi
call near ptr _ZN11CAutomobile19ProcessSwingingDoorEi6eDoors
push 5
push 9
mov ecx, esi
call near ptr _ZN11CAutomobile19ProcessSwingingDoorEi6eDoors
push 0
push 010h
mov ecx, esi
call near ptr _ZN11CAutomobile19ProcessSwingingDoorEi6eDoors
push 1
push 011h
mov ecx, esi
call near ptr _ZN11CAutomobile19ProcessSwingingDoorEi6eDoors
lea edi, [esi + 06ACh]
mov ebx, 3
mov edi, edi
loc_6ac080:
mov ax, word ptr [edi]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jle short loc_6ac0dc
push 0BF800000h
push 0BF800000h
sub esp, 0Ch
mov ecx, esp
lea edx, [esi + 08C0h]
mov ebp, dword ptr [edx]
mov dword ptr [ecx], ebp
mov ebp, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 4], ebp
mov dword ptr [ecx + 8], edx
sub esp, 0Ch
lea ecx, [esi + 08B4h]
mov ebp, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], ebp
mov ebp, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], ebp
mov dword ptr [edx + 8], ecx
movsx edx, ax
mov eax, dword ptr [esi + edx*4 + 0648h]
push eax
push esi
mov ecx, edi
call near ptr _ZN14CBouncingPanel12ProcessPanelEP8CVehicleP7RwFrame7CVectorS4_ff
loc_6ac0dc:
add edi, 020h
dec ebx
jne short loc_6ac080
mov edi, 0220h
cmp word ptr [esi + 022h], di
mov eax, 1
jne short loc_6ac0f7
mov eax, 015h
loc_6ac0f7:
cmp byte ptr [esi + 0717h], 1
jne near ptr loc_6ac232
mov eax, dword ptr [esi + eax*4 + 0648h]
test eax, eax
je near ptr loc_6ac232
push 0
add eax, 010h
push eax
lea ecx, [esp + 09Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov ecx, dword ptr [esp + 0C4h]
mov eax, dword ptr [esp + 0CCh]
mov edx, dword ptr [esp + 0C8h]
mov dword ptr [esp + 064h], ecx
lea ecx, [esp + 064h]
mov dword ptr [esp + 06Ch], eax
mov eax, dword ptr [esi + 014h]
push ecx
mov dword ptr [esp + 06Ch], edx
push eax
lea edx, [esp + 090h]
push edx
mov dword ptr [esp + 050h], 0
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 058h], 0
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
add esp, 0Ch
lea eax, [esp + 088h]
push eax
lea ecx, [esi + 08C0h]
push ecx
lea edx, [esi + 08B4h]
push edx
push esi
lea ecx, [esi + 070Ch]
call near ptr _ZN5CDoor7ProcessEP8CVehicleR7CVectorS3_S3_
fld dword ptr [esi + 0718h]
movzx eax, byte ptr [esi + 0716h]
fstp dword ptr [esp + eax*4 + 044h]
mov ecx, dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 044h]
push ecx
push edx
push eax
lea ecx, [esp + 0A0h]
call near ptr _ZN7CMatrix9SetRotateEfff
cmp word ptr [esi + 022h], di
jne short loc_6ac1f0
movzx ecx, word ptr [esi + 086Ch]
mov dword ptr [esp + 014h], ecx
push ecx
lea ecx, [esp + 098h]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_87100c]
fstp dword ptr [esp]
call near ptr _ZN7CMatrix7RotateXEf
loc_6ac1f0:
fld dword ptr [esp + 064h]
lea ecx, [esp + 094h]
fadd dword ptr [esp + 0C4h]
fstp dword ptr [esp + 0C4h]
fld dword ptr [esp + 068h]
fadd dword ptr [esp + 0C8h]
fstp dword ptr [esp + 0C8h]
fld dword ptr [esp + 0CCh]
fadd dword ptr [esp + 06Ch]
fstp dword ptr [esp + 0CCh]
call near ptr _ZNK7CMatrix8UpdateRWEv
loc_6ac232:
fld dword ptr [esi + 04Ch]
lea edx, [esi + 08B4h]
fadd dword ptr [esi + 064h]
fld dword ptr [esi + 048h]
fadd dword ptr [esi + 060h]
fld dword ptr [esi + 044h]
fadd dword ptr [esi + 05Ch]
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [edx], eax
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 034h]
mov eax, dword ptr [esp + 034h]
mov dword ptr [edx + 8], eax
fld dword ptr [esi + 058h]
fadd dword ptr [esi + 070h]
lea ecx, [esi + 08C0h]
fld dword ptr [esi + 054h]
fadd dword ptr [esi + 06Ch]
fld dword ptr [esi + 050h]
fadd dword ptr [esi + 068h]
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx], edx
fstp dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
mov dword ptr [ecx + 4], eax
mov ax, word ptr [esi + 022h]
fstp dword ptr [esp + 034h]
cmp ax, 01A8h
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx + 8], edx
jne near ptr loc_6ac40c
fld dword ptr [esi + 049Ch]
fabs
fcomp dword ptr ds:[fZero]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fnstsw ax
test ah, 041h
jne short loc_6ac2d3
fmul dword ptr ds:[unk_858b8c]
jmp short loc_6ac2d9
loc_6ac2d3:
fmul dword ptr ds:[unk_858c24]
loc_6ac2d9:
mov ecx, dword ptr [esi + 0698h]
fstp dword ptr [esp + 060h]
mov eax, dword ptr [esp + 060h]
push 0
push eax
push 1
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
fld dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858ce8]
mov edx, dword ptr [esi + 06A8h]
push 0
push ecx
fstp dword ptr [esp]
push 1
push edx
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
xor ebp, ebp
mov edi, offset unk_8d31f0
lea ebx, [esi + 0838h]
loc_6ac328:
mov eax, dword ptr [edi]
test eax, eax
je short loc_6ac3a9
mov eax, dword ptr [esi + eax*4 + 0648h]
test eax, eax
je short loc_6ac3a9
push 0
add eax, 010h
push eax
lea ecx, [esp + 09Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov eax, dword ptr [esp + 0C4h]
mov ecx, dword ptr [esp + 0C8h]
mov edx, dword ptr [esp + 0CCh]
mov dword ptr [esp + 064h], eax
mov eax, dword ptr [esp + 070h]
mov dword ptr [esp + 068h], ecx
mov dword ptr [esp + 06Ch], edx
mov ecx, dword ptr [eax + 010h]
fld dword ptr [ecx + ebp*1 + 4]
mov edx, dword ptr [esi + 0384h]
fsub dword ptr [esp + 0C8h]
lea eax, [ecx + ebp*1]
fld dword ptr [eax + 8]
lea ecx, [esp + 094h]
fsub dword ptr [edx + 0B8h]
fsubr dword ptr [ebx]
fdiv st(0), st(1)
fstp dword ptr [esp + 0ACh]
fstp st(0)
call near ptr _ZNK7CMatrix8UpdateRWEv
loc_6ac3a9:
add edi, 4
add ebx, 4
add ebp, 020h
cmp edi, offset unk_8d31fc
jl near ptr loc_6ac328
mov ecx, dword ptr [esp + 038h]
push 0
lea eax, [esp + 068h]
push eax
push 1
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
mov edx, dword ptr [esp + 064h]
mov eax, dword ptr [esp + 068h]
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esi + 0844h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esi + 083Ch]
mov edx, dword ptr [esi + 06A4h]
push eax
push ecx
push edx
mov ecx, esi
call near ptr _ZN8CVehicle23SetTransmissionRotationEP7RwFrameff7CVectorb
jmp near ptr loc_6acbc7
loc_6ac40c:
cmp ax, 01E6h
jne short loc_6ac43b
movzx eax, word ptr [esi + 086Ch]
mov dword ptr [esp + 014h], eax
push 1
push ecx
fild dword ptr [esp + 01Ch]
mov ecx, dword ptr [esi + 0698h]
fmul dword ptr ds:[unk_871010]
fstp dword ptr [esp]
push 0
push ecx
jmp near ptr loc_6acbc0
loc_6ac43b:
cmp ax, 020Ch
jne near ptr loc_6ac4d9
mov dl, byte ptr [esi + 036h]
and dl, 0F8h
cmp dl, 028h
je near ptr loc_6acbc7
mov eax, dword ptr ds:[unk_871050]
mov ecx, dword ptr [esi + 0698h]
push 1
push eax
push 0
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
movzx edx, word ptr [esi + 086Ch]
movsx eax, word ptr ds:[unk_8d314c]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [esi + 069Ch]
push 1
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], eax
fidiv dword ptr [esp + 018h]
fadd dword ptr ds:[unk_858b8c]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871054]
fadd dword ptr [esi + 0958h]
fst dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
fstp dword ptr [esi + 0958h]
push ecx
push 1
push edx
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
mov eax, dword ptr ds:[unk_871050]
mov ecx, dword ptr [esi + 069Ch]
push 0
push eax
push 0
push ecx
jmp near ptr loc_6acbc0
loc_6ac4d9:
cmp ax, 01BBh
jne short loc_6ac507
movzx edx, word ptr [esi + 086Ch]
mov eax, dword ptr [esi + 0698h]
mov dword ptr [esp + 014h], edx
push 1
push ecx
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_87100c]
fstp dword ptr [esp]
push 0
jmp near ptr loc_6acbbf
loc_6ac507:
cmp ax, 020Dh
jne near ptr loc_6ac6d9
movzx ecx, word ptr [esi + 086Ch]
movzx edx, word ptr ds:[unk_8d313c]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esi + 0698h]
push 1
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], edx
fmul dword ptr ds:[unk_8d3144]
fidiv dword ptr [esp + 018h]
fstp dword ptr [esp + 054h]
mov eax, dword ptr [esp + 054h]
push eax
push 0
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
fld dword ptr [esp + 050h]
mov ecx, dword ptr [esi + 04C8h]
test ecx, ecx
je near ptr loc_6ac662
fmul dword ptr ds:[fMinusOne]
mov edx, dword ptr [ecx]
push esi
push 1
lea eax, [esp + 04Ch]
fstp dword ptr [esp + 058h]
push eax
call dword ptr [edx + 0ECh]
test al, al
je near ptr loc_6acbc7
mov eax, dword ptr [esi + 04C8h]
mov edx, dword ptr [esi]
push eax
push 1
lea ecx, [esp + 034h]
push ecx
mov ecx, esi
call dword ptr [edx + 0F0h]
test al, al
je near ptr loc_6acbc7
fld dword ptr [esp + 044h]
mov eax, dword ptr [esi + 014h]
fsub dword ptr [esp + 02Ch]
push 1
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 050h]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 050h]
fmul dword ptr [eax + 018h]
fld dword ptr [esp + 04Ch]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 048h]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fdiv dword ptr ds:[unk_8d3148]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
call near ptr __CIasin
mov edx, dword ptr [esi + 069Ch]
fadd dword ptr [esp + 054h]
push ecx
mov ecx, esi
fstp dword ptr [esp]
push 0
push edx
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
fld dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 014h]
fmul dword ptr [eax + 8]
fld dword ptr [esp + 048h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esp + 044h]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr ds:[fMinusOne]
fdiv dword ptr ds:[unk_8d3148]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fstp st(0)
fld dword ptr [esp + 014h]
call near ptr __CIasin
mov ecx, dword ptr [esi + 069Ch]
fstp dword ptr [esp + 050h]
mov eax, dword ptr [esp + 050h]
push 0
push eax
push 1
push ecx
jmp near ptr loc_6acbc0
loc_6ac662:
mov edx, dword ptr [esi + 069Ch]
fchs
push 1
push ecx
fstp dword ptr [esp]
push 0
push edx
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
cmp word ptr [esi + 06ACh], 015h
jne near ptr loc_6acbc7
mov eax, dword ptr [esi + 069Ch]
push 0
add eax, 010h
push eax
lea ecx, [esp + 09Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esp + 0B8h]
fadd dword ptr [esi + 06B4h]
lea ecx, [esp + 094h]
fstp dword ptr [esp + 0B8h]
fld dword ptr [esp + 0B4h]
fadd dword ptr [esi + 06B8h]
fstp dword ptr [esp + 0B4h]
call near ptr _ZNK7CMatrix8UpdateRWEv
jmp near ptr loc_6acbc7
loc_6ac6d9:
cmp ax, 0213h
jne short loc_6ac71c
movzx ecx, word ptr [esi + 086Ch]
movzx edx, word ptr ds:[unk_8d313c]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esi + 0698h]
push 1
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], edx
fmul dword ptr ds:[unk_8d3144]
fidiv dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
push eax
push 0
push ecx
jmp near ptr loc_6acbc0
loc_6ac71c:
cmp ax, 0212h
jne near ptr loc_6ac7ab
mov ecx, dword ptr [esi + 0698h]
test ecx, ecx
je short loc_6ac7ab
mov eax, dword ptr ds:[unk_a9b910]
mov eax, dword ptr [eax + 01Ch]
push 014h
push eax
call near ptr _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi
mov ecx, dword ptr [esi + 0698h]
add eax, 040h
mov edi, dword ptr [eax]
mov ebx, dword ptr [eax + 4]
mov edx, dword ptr [eax + 8]
movzx eax, word ptr [esi + 086Ch]
mov dword ptr [esp + 01Ch], eax
add esp, 8
mov dword ptr [esp + 034h], edx
fild dword ptr [esp + 014h]
add ecx, 010h
push 0
push ecx
fmul dword ptr ds:[unk_871014]
lea ecx, [esp + 09Ch]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 03Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov edx, dword ptr [esp + 034h]
push edx
push ebx
push edi
lea ecx, [esp + 0A0h]
call near ptr _ZN7CMatrix16SetTranslateOnlyEfff
lea ecx, [esp + 094h]
call near ptr _ZNK7CMatrix8UpdateRWEv
jmp near ptr loc_6acbc7
loc_6ac7ab:
cmp ax, 0214h
jne near ptr loc_6aca37
fld dword ptr [esi + 0958h]
fcomp dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
jne short loc_6ac7da
fld dword ptr [esi + 0958h]
fsub dword ptr ds:[_twoPi]
fstp dword ptr [esi + 0958h]
loc_6ac7da:
mov ecx, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
je short loc_6ac82f
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_6ac82f
fld dword ptr ds:[fZero]
jmp short loc_6ac870
loc_6ac82f:
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6ac85a
fld dword ptr ds:[unk_858b1c]
jmp short loc_6ac870
loc_6ac85a:
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
loc_6ac870:
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, dword ptr [esi + 069Ch]
push 1
fsubr dword ptr [esi + 0958h]
fst dword ptr [esi + 0958h]
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
push eax
push 0
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
mov ecx, dword ptr [esp + 038h]
push 0
lea edx, [esp + 0E4h]
push edx
push 0
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
mov eax, dword ptr [esi + 0698h]
push 0
add eax, 010h
push eax
lea ecx, [esp + 09Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esi + 0838h]
fadd dword ptr [esi + 0840h]
mov ecx, dword ptr [esp + 0C4h]
mov edx, dword ptr [esp + 0C8h]
mov eax, dword ptr [esp + 0CCh]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esi + 0838h]
push 1
fsub dword ptr [esi + 0840h]
push ecx
fld dword ptr [esp + 0D0h]
mov dword ptr [esp + 06Ch], ecx
fsub dword ptr [esp + 0ECh]
mov ecx, dword ptr [esi + 0698h]
fxch st(2)
mov dword ptr [esp + 070h], edx
fsub dword ptr [esp + 0F0h]
mov dword ptr [esp + 074h], eax
fxch st(1)
fxch st(2)
fpatan
fxch st(1)
fxch st(1)
fchs
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 0E8h]
fabs
db 0DCh,0C0h ; fadd st(0), st(0)
fpatan
fstp dword ptr [esp + 07Ch]
fld dword ptr [esp + 01Ch]
fadd dword ptr ds:[_Pi]
fstp dword ptr [esp]
push 0
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
mov edx, dword ptr [esp + 074h]
mov eax, dword ptr [esi + 0698h]
push 0
push edx
push 1
push eax
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 028h]
mov dword ptr [esp + 040h], 0
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6ac9f1
mov al, byte ptr [esi + 0486h]
test al, al
jne short loc_6ac9f1
mov al, byte ptr [esi + 0487h]
test al, al
jne short loc_6ac9f1
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 014h], ecx
fld dword ptr [esp + 014h]
call near ptr __CIasin
fst dword ptr [esp + 040h]
fcomp dword ptr ds:[unk_8d31ec]
fnstsw ax
test ah, 041h
jne short loc_6ac9d4
mov edx, dword ptr ds:[unk_8d31ec]
mov dword ptr [esp + 040h], edx
jmp short loc_6ac9f1
loc_6ac9d4:
fld dword ptr ds:[unk_8d31ec]
fchs
fld dword ptr [esp + 040h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6ac9ef
fstp dword ptr [esp + 040h]
jmp short loc_6ac9f1
loc_6ac9ef:
fstp st(0)
loc_6ac9f1:
fld dword ptr ds:[unk_8d31e8]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld dword ptr ds:[fOne]
mov ecx, dword ptr [esi + 064Ch]
fsub st(0), st(1)
push 1
fmul dword ptr [esp + 044h]
fxch st(1)
fmul dword ptr [esi + 094Ch]
faddp st(1), st(0)
fst dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
fstp dword ptr [esi + 094Ch]
push eax
push 1
push ecx
jmp near ptr loc_6acbc0
loc_6aca37:
cmp ax, 0238h
je near ptr loc_6acade
cmp ax, 01B2h
je near ptr loc_6acade
cmp ax, 01B0h
je short loc_6acaae
cmp ax, 0259h
je short loc_6acaae
cmp ax, 0197h
jne short loc_6aca8d
mov edx, dword ptr [esi + 0950h]
mov eax, dword ptr [esi + 0698h]
push 1
push edx
push 0
push eax
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
mov ecx, dword ptr [esi + 094Ch]
mov edx, dword ptr [esi + 0698h]
push 0
push ecx
push 2
push edx
jmp near ptr loc_6acbc0
loc_6aca8d:
cmp ax, 01DDh
jne near ptr loc_6acbc7
mov eax, dword ptr [esi + 0958h]
mov ecx, dword ptr [esi + 0698h]
push 1
push eax
push 0
push ecx
jmp near ptr loc_6acbc0
loc_6acaae:
mov edx, dword ptr [esi + 094Ch]
mov eax, dword ptr [esi + 0698h]
push 1
push edx
push 2
push eax
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
mov ecx, dword ptr [esi + 0950h]
mov edx, dword ptr [esi + 069Ch]
push 1
push ecx
push 0
push edx
jmp near ptr loc_6acbc0
loc_6acade:
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
xor ebp, ebp
mov edi, offset unk_8d31d8
lea ebx, [esi + 0838h]
loc_6acaf2:
mov eax, dword ptr [edi]
mov eax, dword ptr [esi + eax*4 + 0648h]
test eax, eax
je short loc_6acb6e
push 0
add eax, 010h
push eax
lea ecx, [esp + 09Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov ecx, dword ptr [esp + 0C4h]
mov edx, dword ptr [esp + 0C8h]
mov eax, dword ptr [esp + 0CCh]
mov dword ptr [esp + 064h], ecx
mov ecx, dword ptr [esp + 070h]
mov dword ptr [esp + 06Ch], eax
mov dword ptr [esp + 068h], edx
mov edx, dword ptr [ecx + 010h]
fld dword ptr [edx + ebp*1]
mov ecx, dword ptr [esi + 0384h]
fsub dword ptr [esp + 0C4h]
lea eax, [edx + ebp*1]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 0B8h]
lea ecx, [esp + 094h]
fsubr dword ptr [ebx]
fdiv st(0), st(1)
fstp dword ptr [esp + 09Ch]
fstp st(0)
call near ptr _ZNK7CMatrix8UpdateRWEv
loc_6acb6e:
add edi, 4
add ebx, 4
add ebp, 020h
cmp edi, offset unk_8d31e8
jl near ptr loc_6acaf2
fld dword ptr [esi + 049Ch]
fabs
fcomp dword ptr ds:[fZero]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fnstsw ax
test ah, 041h
jne short loc_6acba6
fmul dword ptr ds:[unk_858b8c]
jmp short loc_6acbac
loc_6acba6:
fmul dword ptr ds:[unk_858c24]
loc_6acbac:
mov eax, dword ptr [esi + 06A8h]
fstp dword ptr [esp + 070h]
mov edx, dword ptr [esp + 070h]
push 0
push edx
push 1
loc_6acbbf:
push eax
loc_6acbc0:
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
loc_6acbc7:
cmp word ptr [esi + 022h], 01EFh
je short loc_6acbf9
mov eax, dword ptr [esi + 038Ch]
test eax, 010000h
je near ptr loc_6acc8b
test eax, 020000h
je near ptr loc_6acc8b
mov eax, dword ptr [esi + 0594h]
test eax, eax
jne near ptr loc_6acc8b
loc_6acbf9:
mov edi, dword ptr [esp + 038h]
push 0
lea ecx, [esp + 068h]
push ecx
push 0
mov ecx, edi
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
mov eax, dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 068h]
push 1
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 07Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esi + 0840h]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esi + 0838h]
mov eax, dword ptr [esi + 0698h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN8CVehicle23SetTransmissionRotationEP7RwFrameff7CVectorb
push 0
lea ecx, [esp + 068h]
push ecx
push 1
mov ecx, edi
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
mov eax, dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 068h]
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 07Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esi + 0844h]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esi + 083Ch]
mov eax, dword ptr [esi + 069Ch]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN8CVehicle23SetTransmissionRotationEP7RwFrameff7CVectorb
loc_6acc8b:
lea ecx, [esp + 094h]
mov dword ptr [esp + 0190h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 0188h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0184h
ret
nop
jpt_6AB36D:
dd offset loc_6ab374
dd offset loc_6aba84
dd offset loc_6abaa3
dd offset loc_6abbb3
dd offset def_6AB36D
loc_6accd0:
db 00h,04h,04h,04h,04h,04h,04h,04h,04h,00h,04h,04h,04h,01h,04h,04h
db 04h,04h,04h,04h,00h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,02h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,03h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,00h,00h,00h
db 00h,08Dh,049h,00h
jpt_6AB39F:
dd offset loc_6ab54e
dd offset loc_6ab4e4
dd offset loc_6ab47a
dd offset loc_6ab410
dd offset loc_6ab3a6
dd offset loc_6ab5c6
loc_6acdac:
db 00h,05h,05h,05h,05h,05h,05h,05h,05h,01h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,02h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,03h,03h,03h
db 04h,090h,090h,090h
.text ends
end
