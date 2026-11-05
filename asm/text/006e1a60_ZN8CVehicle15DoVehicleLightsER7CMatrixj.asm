.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN12CPointLights8AddLightEh7CVectorS0_ffffhbP7CEntity:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CVector15NormaliseAndMagEv:near
extern _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb:near
extern _ZN8CVehicle17DoHeadLightEffectEiR7CMatrixhh:near
extern _ZN8CVehicle17DoTailLightEffectEiR7CMatrixhhjh:near
extern _ZN8CVehicle21DoHeadLightReflectionER7CMatrixjhh:near
extern _ZN8CVehicle22GetVehicleLightsStatusEv:near
extern _ZN8CVehicle24ms_forceVehicleLightsOffE:byte
extern _ZNK14CDamageManager14GetLightStatusE7eLights:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _max_0:near
extern fOne:byte
extern fTrainPlaneLODDistance:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern sniperZoomValue:byte
extern sub_4f4ce0:near
extern unk_858628:byte
extern unk_858a10:byte
extern unk_858a20:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c20:byte
extern unk_858c24:byte
extern unk_862d6c:byte
extern unk_862e1c:byte
extern unk_863b34:byte
extern unk_871e28:byte
extern unk_871e2c:byte
extern unk_871fd8:byte
extern unk_871fdc:byte
extern unk_8d3684:byte
extern unk_8d368c:byte
extern unk_8d3690:byte
extern unk_8d3694:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f081:byte
extern unk_b6f118:byte
extern unk_b6f1a8:byte
public _ZN8CVehicle15DoVehicleLightsER7CMatrixj
public loc_6e1ad0
public loc_6e1add
public loc_6e1afa
public loc_6e1b04
public loc_6e1b0c
public loc_6e1b15
public loc_6e1b1f
public loc_6e1b23
public loc_6e1b2f
public loc_6e1b39
public loc_6e1b55
public loc_6e1b5a
public loc_6e1b64
public loc_6e1b6e
public loc_6e1b77
public loc_6e1b7c
public loc_6e1b86
public loc_6e1b8c
public loc_6e1ba8
public loc_6e1bb7
public loc_6e1bd9
public loc_6e1be3
public loc_6e1c0c
public loc_6e1c13
public loc_6e1c17
public loc_6e1c8e
public loc_6e1cb7
public loc_6e1cce
public loc_6e1ceb
public loc_6e1d0b
public loc_6e1d12
public loc_6e1d17
public loc_6e1d3a
public loc_6e1d41
public loc_6e1d46
public loc_6e1d5f
public loc_6e1d66
public loc_6e1d6b
public loc_6e1d8c
public loc_6e1d93
public loc_6e1d98
public loc_6e1da7
public loc_6e1db6
public loc_6e1e35
public loc_6e1e9c
public loc_6e1eb0
public loc_6e1eb4
public loc_6e1ef2
public loc_6e1ef6
public loc_6e1f2f
public loc_6e1f31
public loc_6e1f8d
public loc_6e1fb1
public loc_6e1fc9
public loc_6e2014
public loc_6e2019
public loc_6e20bb
public loc_6e20e6
public loc_6e2132
public loc_6e213e
public loc_6e215b
public loc_6e21a7
public loc_6e2201
public loc_6e220f
public loc_6e2236
public loc_6e2249
public loc_6e229f
public loc_6e22c0
public loc_6e22c2
public loc_6e231e
public loc_6e2342
public loc_6e235a
public loc_6e23b3
public loc_6e23b8
public loc_6e245a
public loc_6e2485
public loc_6e24d1
public loc_6e24dd
public loc_6e24fa
public loc_6e2546
public loc_6e25a0
public loc_6e25ae
public loc_6e25d5
public loc_6e25e8
public loc_6e263b
public loc_6e264f
public loc_6e2653
public loc_6e2692
public loc_6e2696
public loc_6e26a6
public loc_6e26be
public loc_6e26c2
public loc_6e26fd
public loc_6e2701
public loc_6e2711
public loc_6e2737
public loc_6e273f
public loc_6e2753
public loc_6e2786
public loc_6e2791
public loc_6e279a
public loc_6e279d
public loc_6e27a3
public loc_6e27ee
public loc_6e2819
public loc_6e281c
public loc_6e2850
public loc_6e28ef
.text segment byte public use32 'CODE'
_ZN8CVehicle15DoVehicleLightsER7CMatrixj:
mov al, byte ptr ds:[_ZN8CVehicle24ms_forceVehicleLightsOffE]
sub esp, 03Ch
test al, al
push ebx
push ebp
push esi
push edi
mov esi, ecx
jne near ptr loc_6e28ef
call near ptr _ZN8CVehicle22GetVehicleLightsStatusEv
mov bl, byte ptr [esi + 0428h]
mov cl, bl
shr cl, 6
and cl, 1
db 03Ah,0C1h ; cmp al, cl
je near ptr loc_6e1bb7
mov dl, byte ptr [esi + 036h]
shr dl, 3
cmp dl, 5
je near ptr loc_6e1bb7
cmp dl, 4
jne near ptr loc_6e1ba8
cmp dword ptr [esi + 0594h], 6
je near ptr loc_6e1ba8
test cl, cl
je near ptr loc_6e1bb7
mov edx, dword ptr ds:[unk_b6f03c]
test edx, edx
lea edi, [edx + 030h]
jne short loc_6e1ad0
mov edi, offset unk_b6f02c
loc_6e1ad0:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6e1add
lea eax, [esi + 4]
loc_6e1add:
fld dword ptr [edi]
lea edi, [edx + 030h]
fsub dword ptr [eax]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6e1b0c
test edx, edx
jne short loc_6e1afa
mov edi, offset unk_b6f02c
loc_6e1afa:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6e1b04
lea eax, [esi + 4]
loc_6e1b04:
fld dword ptr [edi]
fsub dword ptr [eax]
fchs
jmp short loc_6e1b23
loc_6e1b0c:
test edx, edx
jne short loc_6e1b15
mov edi, offset unk_b6f02c
loc_6e1b15:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6e1b1f
lea eax, [esi + 4]
loc_6e1b1f:
fld dword ptr [edi]
fsub dword ptr [eax]
loc_6e1b23:
test edx, edx
lea edi, [edx + 030h]
jne short loc_6e1b2f
mov edi, offset unk_b6f02c
loc_6e1b2f:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6e1b39
lea eax, [esi + 4]
loc_6e1b39:
fld dword ptr [edi + 4]
fsub dword ptr [eax + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6e1b6e
test edx, edx
je short loc_6e1b55
add edx, 030h
jmp short loc_6e1b5a
loc_6e1b55:
mov edx, offset unk_b6f02c
loc_6e1b5a:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6e1b64
lea eax, [esi + 4]
loc_6e1b64:
fld dword ptr [edx + 4]
fsub dword ptr [eax + 4]
fchs
jmp short loc_6e1b8c
loc_6e1b6e:
test edx, edx
je short loc_6e1b77
add edx, 030h
jmp short loc_6e1b7c
loc_6e1b77:
mov edx, offset unk_b6f02c
loc_6e1b7c:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6e1b86
lea eax, [esi + 4]
loc_6e1b86:
fld dword ptr [edx + 4]
fsub dword ptr [eax + 4]
loc_6e1b8c:
fadd st(0), st(1)
fcomp dword ptr ds:[unk_858628]
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_6e1bb7
and bl, 0BFh
mov byte ptr [esi + 0428h], bl
jmp short loc_6e1bb7
loc_6e1ba8:
shl al, 6
xor al, bl
and al, 040h
xor al, bl
mov byte ptr [esi + 0428h], al
loc_6e1bb7:
mov al, byte ptr [esi + 04A8h]
xor cl, cl
shr al, 3
and al, 3
mov byte ptr [esp + 013h], cl
mov byte ptr [esp + 012h], cl
je short loc_6e1be3
cmp al, 1
jne short loc_6e1bd9
and byte ptr [esi + 0428h], 0BFh
loc_6e1bd9:
cmp al, 2
jne short loc_6e1be3
mov cl, 1
mov byte ptr [esp + 013h], cl
loc_6e1be3:
mov ax, word ptr [esi + 045Ch]
test ax, ax
je short loc_6e1c17
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_6e1c17
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 028h
je short loc_6e1c17
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test ah, 1
je short loc_6e1c0c
mov cl, 1
jmp short loc_6e1c13
loc_6e1c0c:
mov byte ptr [esp + 012h], 1
xor cl, cl
loc_6e1c13:
mov byte ptr [esp + 013h], cl
loc_6e1c17:
cmp word ptr [esi + 022h], 01DDh
jne near ptr loc_6e1cce
mov dl, byte ptr [esi + 036h]
and dl, 0F8h
cmp dl, 028h
je near ptr loc_6e1cce
mov al, byte ptr [esi + 0428h]
test al, 010h
je near ptr loc_6e1cce
test al, 040h
jne short loc_6e1c8e
test cl, cl
jne short loc_6e1c8e
mov ecx, esi
call near ptr sub_4f4ce0
test al, al
jne short loc_6e1c8e
fld dword ptr [esi + 0958h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6e1cce
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
fmul dword ptr ds:[unk_871e2c]
fsubr dword ptr [esi + 0958h]
fstp dword ptr [esp]
push 0
call near ptr _max_0
fstp dword ptr [esi + 0958h]
add esp, 8
jmp short loc_6e1cce
loc_6e1c8e:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871e2c]
fadd dword ptr [esi + 0958h]
fld dword ptr ds:[unk_871e28]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6e1cb7
fstp st(0)
fld dword ptr ds:[unk_871e28]
loc_6e1cb7:
fst dword ptr [esi + 0958h]
fcomp dword ptr ds:[unk_871e28]
fnstsw ax
test ah, 5
jnp near ptr loc_6e28ef
loc_6e1cce:
mov cl, byte ptr [esi + 0584h]
mov eax, dword ptr [esi + 0590h]
and cl, 0F0h
xor edi, edi
test eax, eax
mov byte ptr [esi + 0584h], cl
jne short loc_6e1ceb
mov edi, esi
loc_6e1ceb:
mov ebx, dword ptr [esp + 054h]
mov ebp, ebx
and ebp, 4
jne short loc_6e1d12
test edi, edi
je short loc_6e1d0b
push 1
lea ecx, [edi + 05A0h]
call near ptr _ZNK14CDamageManager14GetLightStatusE7eLights
test eax, eax
je short loc_6e1d12
loc_6e1d0b:
mov byte ptr [esp + 014h], 0
jmp short loc_6e1d17
loc_6e1d12:
mov byte ptr [esp + 014h], 1
loc_6e1d17:
mov eax, ebx
and eax, 1
mov dword ptr [esp + 01Ch], eax
je short loc_6e1d41
test ebp, ebp
jne short loc_6e1d3a
test edi, edi
je short loc_6e1d41
push ebp
lea ecx, [edi + 05A0h]
call near ptr _ZNK14CDamageManager14GetLightStatusE7eLights
test eax, eax
jne short loc_6e1d41
loc_6e1d3a:
mov byte ptr [esp + 018h], 1
jmp short loc_6e1d46
loc_6e1d41:
mov byte ptr [esp + 018h], 0
loc_6e1d46:
test ebp, ebp
jne short loc_6e1d66
test edi, edi
je short loc_6e1d5f
push 3
lea ecx, [edi + 05A0h]
call near ptr _ZNK14CDamageManager14GetLightStatusE7eLights
test eax, eax
je short loc_6e1d66
loc_6e1d5f:
mov byte ptr [esp + 010h], 0
jmp short loc_6e1d6b
loc_6e1d66:
mov byte ptr [esp + 010h], 1
loc_6e1d6b:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
je short loc_6e1d93
test ebp, ebp
jne short loc_6e1d8c
test edi, edi
je short loc_6e1d93
push 3
lea ecx, [edi + 05A0h]
call near ptr _ZNK14CDamageManager14GetLightStatusE7eLights
test eax, eax
jne short loc_6e1d93
loc_6e1d8c:
mov byte ptr [esp + 011h], 1
jmp short loc_6e1d98
loc_6e1d93:
mov byte ptr [esp + 011h], 0
loc_6e1d98:
test bl, 010h
je short loc_6e1da7
mov byte ptr [esp + 018h], 0
mov byte ptr [esp + 014h], 0
loc_6e1da7:
test bl, 020h
je short loc_6e1db6
mov byte ptr [esp + 011h], 0
mov byte ptr [esp + 010h], 0
loc_6e1db6:
mov al, byte ptr [esi + 0428h]
test al, 010h
je near ptr loc_6e28ef
test al, 040h
jne near ptr loc_6e1e9c
mov al, byte ptr [esp + 013h]
test al, al
jne near ptr loc_6e1e9c
mov al, byte ptr [esp + 012h]
test al, al
jne near ptr loc_6e1eb0
mov al, byte ptr [esp + 010h]
mov edi, dword ptr [esp + 050h]
test al, al
sete al
push 0
push ebx
mov ecx, esi
push eax
push 1
push edi
push 0
call near ptr _ZN8CVehicle17DoTailLightEffectEiR7CMatrixhhjh
mov cl, byte ptr [esi + 0584h]
shl al, 2
xor al, cl
and al, 4
xor cl, al
mov al, cl
test al, 4
mov byte ptr [esi + 0584h], cl
je short loc_6e1e35
mov al, byte ptr [esp + 010h]
test al, al
sete al
push 0
push ebx
mov ecx, esi
push eax
push 1
push edi
push 1
call near ptr _ZN8CVehicle17DoTailLightEffectEiR7CMatrixhhjh
loc_6e1e35:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
je near ptr loc_6e28ef
mov dl, byte ptr [esp + 011h]
test dl, dl
sete al
push 0
push ebx
mov ecx, esi
push eax
push 0
push edi
push 0
call near ptr _ZN8CVehicle17DoTailLightEffectEiR7CMatrixhhjh
mov cl, byte ptr [esi + 0584h]
shl al, 3
xor al, cl
and al, 8
xor cl, al
mov al, cl
test al, 8
mov byte ptr [esi + 0584h], cl
je near ptr loc_6e28ef
mov dl, byte ptr [esp + 011h]
test dl, dl
sete al
push 0
push ebx
mov ecx, esi
push eax
push 0
push edi
push 1
call near ptr _ZN8CVehicle17DoTailLightEffectEiR7CMatrixhhjh
pop edi
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret 8
loc_6e1e9c:
mov al, byte ptr [esp + 012h]
test al, al
jne short loc_6e1eb0
mov al, byte ptr [esp + 014h]
test al, al
je short loc_6e1eb0
xor al, al
jmp short loc_6e1eb4
loc_6e1eb0:
xor eax, eax
mov al, 1
loc_6e1eb4:
mov edi, dword ptr [esp + 050h]
push eax
push 1
push edi
push 0
mov ecx, esi
call near ptr _ZN8CVehicle17DoHeadLightEffectEiR7CMatrixhh
mov cl, byte ptr [esi + 0584h]
mov dl, byte ptr [esi + 0584h]
mov bl, byte ptr [esp + 012h]
xor cl, al
and cl, 1
xor dl, cl
test bl, bl
mov byte ptr [esi + 0584h], dl
jne short loc_6e1ef2
mov al, byte ptr [esp + 018h]
test al, al
je short loc_6e1ef2
xor al, al
jmp short loc_6e1ef6
loc_6e1ef2:
xor eax, eax
mov al, 1
loc_6e1ef6:
push eax
push 0
push edi
push 0
mov ecx, esi
call near ptr _ZN8CVehicle17DoHeadLightEffectEiR7CMatrixhh
mov cl, byte ptr [esi + 0584h]
shl al, 1
xor al, cl
and al, 2
mov dl, cl
xor dl, al
mov al, dl
test al, 1
mov byte ptr [esi + 0584h], dl
je near ptr loc_6e229f
test bl, bl
jne short loc_6e1f2f
mov al, byte ptr [esp + 014h]
test al, al
jne short loc_6e1f31
loc_6e1f2f:
mov bl, 1
loc_6e1f31:
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 05Ch]
add eax, 018h
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 030h], eax
fld dword ptr [esp + 028h]
mov dword ptr [esp + 02Ch], edx
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6e1f8d
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6e1f8d
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_6e229f
loc_6e1f8d:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6e1fb1
add eax, 010h
mov ecx, dword ptr [eax]
mov dword ptr [esp + 034h], ecx
fld dword ptr [esp + 034h]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 038h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 03Ch], eax
jmp short loc_6e1fc9
loc_6e1fb1:
fld dword ptr [esi + 010h]
mov dword ptr [esp + 03Ch], 0
fsin
fchs
fld dword ptr [esi + 010h]
fcos
fstp dword ptr [esp + 038h]
loc_6e1fc9:
fmul dword ptr ds:[g_blendDistInv_]
mov ebp, dword ptr ds:[unk_b6f03c]
test ebp, ebp
fld dword ptr [esp + 038h]
fmul dword ptr ds:[g_blendDistInv_]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[g_blendDistInv_]
fstp dword ptr [esp + 03Ch]
fxch st(1)
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 040h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 048h]
je short loc_6e2014
add ebp, 030h
jmp short loc_6e2019
loc_6e2014:
mov ebp, offset unk_b6f02c
loc_6e2019:
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 02Ch]
push edi
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [ebp + 8]
fsub dword ptr [eax + 8]
add esp, 0Ch
fld dword ptr [ebp + 4]
lea ecx, [esp + 034h]
fsub dword ptr [eax + 4]
fld dword ptr [ebp]
fsub dword ptr [eax]
fstp dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
fstp dword ptr [esp + 03Ch]
call near ptr _ZN7CVector15NormaliseAndMagEv
test bl, bl
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 03Ch]
fmul dword ptr [edi + 018h]
fld dword ptr [esp + 038h]
fmul dword ptr [edi + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 034h]
fmul dword ptr [edi + 010h]
faddp st(1), st(0)
fstp dword ptr [esp + 050h]
jne near ptr loc_6e229f
fld dword ptr [esp + 050h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6e229f
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 010h
jne short loc_6e20bb
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je near ptr loc_6e229f
loc_6e20bb:
fld dword ptr [esp + 050h]
mov ebp, dword ptr [esi + 0594h]
cmp ebp, 6
fsqrt
fstp dword ptr [esp + 050h]
fld dword ptr ds:[unk_858c20]
jne short loc_6e20e6
cmp word ptr [esi + 022h], 01C1h
je short loc_6e20e6
fstp st(0)
fld dword ptr ds:[unk_862e1c]
loc_6e20e6:
fld dword ptr [esp + 050h]
mov ebx, dword ptr [esp + 050h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne near ptr loc_6e21a7
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858a10]
fnstsw ax
test ah, 5
jp near ptr loc_6e21a7
mov ecx, dword ptr [esi + 0384h]
test dword ptr [ecx + 0D0h], 0400000h
je short loc_6e2132
mov eax, 096h
mov ecx, eax
mov edx, 0C3h
jmp short loc_6e213e
loc_6e2132:
mov eax, 0A0h
mov ecx, eax
mov edx, 08Ch
loc_6e213e:
cmp ebp, 6
mov dword ptr [esp + 020h], 03D99999Ah
jne short loc_6e215b
cmp word ptr [esi + 022h], 01C1h
je short loc_6e215b
mov dword ptr [esp + 020h], 03E99999Ah
loc_6e215b:
push 0
fld dword ptr ds:[unk_b6f118]
push 0
fmul dword ptr ds:[fTrainPlaneLODDistance]
push 041700000h
push 0
mov ebp, dword ptr [esp + 030h]
push 03E99999Ah
push 0
push ebx
push 0
push 0
push 0
push 0
push 4
push ecx
fstp dword ptr [esp]
push ebp
lea ebp, [esp + 078h]
push ebp
push 0FFh
push edx
push eax
push ecx
lea eax, [esi + 7]
push esi
push eax
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
add esp, 054h
loc_6e21a7:
fld dword ptr [esp + 050h]
mov eax, dword ptr [esi + 0594h]
cmp eax, 6
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[unk_858c24]
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_862d6c]
fsubr dword ptr ds:[fOne]
fmul dword ptr [esp + 050h]
fmul dword ptr ds:[unk_8d3684]
fstp dword ptr [esp + 050h]
jne short loc_6e220f
cmp word ptr [esi + 022h], 01C1h
je short loc_6e220f
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6e2201
fstp st(0)
fld dword ptr ds:[fOne]
loc_6e2201:
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 050h]
loc_6e220f:
mov edx, dword ptr [esi + 0384h]
test dword ptr [edx + 0D0h], 0400000h
je short loc_6e2236
fld dword ptr ds:[unk_858a20]
fmul st(0), st(1)
call near ptr __ftol2
fmul dword ptr ds:[sniperZoomValue]
jmp short loc_6e2249
loc_6e2236:
fld dword ptr ds:[unk_863b34]
fmul st(0), st(1)
call near ptr __ftol2
fmul dword ptr ds:[unk_871fd8]
loc_6e2249:
mov ebp, eax
call near ptr __ftol2
fld dword ptr ds:[unk_b6f118]
push 0
fmul dword ptr ds:[fTrainPlaneLODDistance]
push 0
push 041700000h
push 0
push 03F000000h
push 0
push ebx
push 0
push 0
push 1
push 0
push 1
push ecx
mov ecx, dword ptr [esp + 084h]
fstp dword ptr [esp]
push ecx
lea edx, [esp + 078h]
push edx
push 080h
push eax
push ebp
push ebp
lea eax, [esi + 3]
push esi
push eax
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
add esp, 054h
loc_6e229f:
test byte ptr [esi + 0584h], 2
je near ptr loc_6e263b
mov al, byte ptr [esp + 012h]
test al, al
jne short loc_6e22c0
mov al, byte ptr [esp + 018h]
test al, al
je short loc_6e22c0
xor bl, bl
jmp short loc_6e22c2
loc_6e22c0:
mov bl, 1
loc_6e22c2:
movsx eax, word ptr [esi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 05Ch]
add ecx, 018h
mov edx, dword ptr [ecx]
mov dword ptr [esp + 028h], edx
mov eax, dword ptr [ecx + 4]
fld dword ptr [esp + 028h]
mov dword ptr [esp + 02Ch], eax
fcomp dword ptr ds:[fZero]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 030h], ecx
fnstsw ax
test ah, 044h
jp short loc_6e231e
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6e231e
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_6e263b
loc_6e231e:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6e2342
add eax, 010h
mov edx, dword ptr [eax]
mov dword ptr [esp + 034h], edx
fld dword ptr [esp + 034h]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 038h], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 03Ch], edx
jmp short loc_6e235a
loc_6e2342:
fld dword ptr [esi + 010h]
mov dword ptr [esp + 03Ch], 0
fsin
fchs
fld dword ptr [esi + 010h]
fcos
fstp dword ptr [esp + 038h]
loc_6e235a:
fmul dword ptr ds:[g_blendDistInv_]
mov ebp, dword ptr ds:[unk_b6f03c]
test ebp, ebp
fld dword ptr [esp + 038h]
fmul dword ptr ds:[g_blendDistInv_]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[g_blendDistInv_]
fstp dword ptr [esp + 048h]
fxch st(1)
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 034h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 048h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 028h]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr [esp + 034h]
fstp dword ptr [esp + 034h]
je short loc_6e23b3
add ebp, 030h
jmp short loc_6e23b8
loc_6e23b3:
mov ebp, offset unk_b6f02c
loc_6e23b8:
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 044h]
push edi
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [ebp + 8]
fsub dword ptr [eax + 8]
add esp, 0Ch
fld dword ptr [ebp + 4]
lea ecx, [esp + 028h]
fsub dword ptr [eax + 4]
fld dword ptr [ebp]
fsub dword ptr [eax]
fstp dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
fstp dword ptr [esp + 030h]
call near ptr _ZN7CVector15NormaliseAndMagEv
test bl, bl
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
fmul dword ptr [edi + 018h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [edi + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 028h]
fmul dword ptr [edi + 010h]
faddp st(1), st(0)
fstp dword ptr [esp + 050h]
jne near ptr loc_6e263b
fld dword ptr [esp + 050h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6e263b
movzx edx, byte ptr ds:[unk_b6f081]
imul edx, edx, 0238h
cmp word ptr [edx + unk_b6f1a8], 010h
jne short loc_6e245a
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je near ptr loc_6e263b
loc_6e245a:
fld dword ptr [esp + 050h]
mov ebp, dword ptr [esi + 0594h]
cmp ebp, 6
fsqrt
fstp dword ptr [esp + 050h]
fld dword ptr ds:[unk_858c20]
jne short loc_6e2485
cmp word ptr [esi + 022h], 01C1h
je short loc_6e2485
fstp st(0)
fld dword ptr ds:[unk_862e1c]
loc_6e2485:
fld dword ptr [esp + 050h]
mov ebx, dword ptr [esp + 050h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne near ptr loc_6e2546
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_858a10]
fnstsw ax
test ah, 5
jp near ptr loc_6e2546
mov eax, dword ptr [esi + 0384h]
test dword ptr [eax + 0D0h], 0400000h
je short loc_6e24d1
mov eax, 096h
mov ecx, eax
mov edx, 0C3h
jmp short loc_6e24dd
loc_6e24d1:
mov eax, 0A0h
mov ecx, eax
mov edx, 08Ch
loc_6e24dd:
cmp ebp, 6
mov dword ptr [esp + 024h], 03D99999Ah
jne short loc_6e24fa
cmp word ptr [esi + 022h], 01C1h
je short loc_6e24fa
mov dword ptr [esp + 024h], 03E99999Ah
loc_6e24fa:
push 0
fld dword ptr ds:[unk_b6f118]
push 0
fmul dword ptr ds:[fTrainPlaneLODDistance]
push 041700000h
push 0
mov ebp, dword ptr [esp + 034h]
push 03E99999Ah
push 0
push ebx
push 0
push 0
push 0
push 0
push 4
push ecx
fstp dword ptr [esp]
push ebp
lea ebp, [esp + 06Ch]
push ebp
push 0FFh
push edx
push eax
push ecx
lea eax, [esi + 6]
push esi
push eax
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
add esp, 054h
loc_6e2546:
fld dword ptr [esp + 050h]
mov eax, dword ptr [esi + 0594h]
cmp eax, 6
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[unk_858c24]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_862d6c]
fsubr dword ptr ds:[fOne]
fmul dword ptr [esp + 050h]
fmul dword ptr ds:[unk_8d3684]
fstp dword ptr [esp + 050h]
jne short loc_6e25ae
cmp word ptr [esi + 022h], 01C1h
je short loc_6e25ae
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6e25a0
fstp st(0)
fld dword ptr ds:[fOne]
loc_6e25a0:
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 050h]
loc_6e25ae:
mov ecx, dword ptr [esi + 0384h]
test dword ptr [ecx + 0D0h], 0400000h
je short loc_6e25d5
fld dword ptr ds:[unk_858a20]
fmul st(0), st(1)
call near ptr __ftol2
fmul dword ptr ds:[sniperZoomValue]
jmp short loc_6e25e8
loc_6e25d5:
fld dword ptr ds:[unk_863b34]
fmul st(0), st(1)
call near ptr __ftol2
fmul dword ptr ds:[unk_871fd8]
loc_6e25e8:
mov ebp, eax
call near ptr __ftol2
fld dword ptr ds:[unk_b6f118]
push 0
fmul dword ptr ds:[fTrainPlaneLODDistance]
push 0
push 041700000h
push 0
mov edx, dword ptr [esp + 060h]
push 03F000000h
push 0
push ebx
push 0
push 0
push 1
push 0
push 1
push ecx
fstp dword ptr [esp]
push edx
lea ecx, [esp + 06Ch]
push ecx
push 080h
push eax
push ebp
push ebp
lea eax, [esi + 2]
push esi
push eax
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
add esp, 054h
loc_6e263b:
mov bl, byte ptr [esp + 012h]
test bl, bl
jne short loc_6e264f
mov al, byte ptr [esp + 010h]
test al, al
je short loc_6e264f
xor al, al
jmp short loc_6e2653
loc_6e264f:
xor eax, eax
mov al, 1
loc_6e2653:
mov ebp, dword ptr [esp + 054h]
push 1
push ebp
push eax
push 1
push edi
push 0
mov ecx, esi
call near ptr _ZN8CVehicle17DoTailLightEffectEiR7CMatrixhhjh
mov cl, byte ptr [esi + 0584h]
shl al, 2
xor al, cl
and al, 4
xor cl, al
mov al, cl
test al, 4
mov byte ptr [esi + 0584h], cl
je short loc_6e26a6
test bl, bl
jne short loc_6e2692
mov al, byte ptr [esp + 010h]
test al, al
je short loc_6e2692
xor al, al
jmp short loc_6e2696
loc_6e2692:
xor eax, eax
mov al, 1
loc_6e2696:
push 1
push ebp
push eax
push 1
push edi
push 1
mov ecx, esi
call near ptr _ZN8CVehicle17DoTailLightEffectEiR7CMatrixhhjh
loc_6e26a6:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
je short loc_6e2711
test bl, bl
jne short loc_6e26be
mov al, byte ptr [esp + 011h]
test al, al
je short loc_6e26be
xor al, al
jmp short loc_6e26c2
loc_6e26be:
xor eax, eax
mov al, 1
loc_6e26c2:
push 1
push ebp
push eax
push 0
push edi
push 0
mov ecx, esi
call near ptr _ZN8CVehicle17DoTailLightEffectEiR7CMatrixhhjh
mov cl, byte ptr [esi + 0584h]
shl al, 3
xor al, cl
and al, 8
xor cl, al
mov al, cl
test al, 8
mov byte ptr [esi + 0584h], cl
je short loc_6e2711
test bl, bl
jne short loc_6e26fd
mov al, byte ptr [esp + 011h]
test al, al
je short loc_6e26fd
xor al, al
jmp short loc_6e2701
loc_6e26fd:
xor eax, eax
mov al, 1
loc_6e2701:
push 1
push ebp
push eax
push 0
push edi
push 1
mov ecx, esi
call near ptr _ZN8CVehicle17DoTailLightEffectEiR7CMatrixhhjh
loc_6e2711:
cmp dword ptr [esi + 0594h], 6
je short loc_6e2737
test bl, bl
jne near ptr loc_6e28ef
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
push edx
push eax
push ebp
push edi
mov ecx, esi
call near ptr _ZN8CVehicle21DoHeadLightReflectionER7CMatrixjhh
jmp short loc_6e273f
loc_6e2737:
test bl, bl
jne near ptr loc_6e28ef
loc_6e273f:
mov al, byte ptr [esp + 014h]
test al, al
jne short loc_6e2753
mov al, byte ptr [esp + 018h]
test al, al
je near ptr loc_6e27ee
loc_6e2753:
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_871fdc]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
mov eax, dword ptr [esi + 014h]
jp short loc_6e2791
test eax, eax
je short loc_6e2786
push 0
push 0
add eax, 030h
push 1
jmp short loc_6e27a3
loc_6e2786:
push 0
push 0
lea eax, [esi + 4]
push 1
jmp short loc_6e27a3
loc_6e2791:
test eax, eax
je short loc_6e279a
add eax, 030h
jmp short loc_6e279d
loc_6e279a:
lea eax, [esi + 4]
loc_6e279d:
push 0
push 0
push 0
loc_6e27a3:
push 03F800000h
push 03F800000h
push 03F800000h
push 041A00000h
sub esp, 0Ch
lea ecx, [edi + 010h]
mov ebx, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], ebx
mov ebx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], ebx
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
push 1
mov dword ptr [edx + 8], eax
call near ptr _ZN12CPointLights8AddLightEh7CVectorS0_ffffhbP7CEntity
add esp, 038h
loc_6e27ee:
fld dword ptr [edi + 010h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fmul dword ptr ds:[unk_858b90]
fld dword ptr [edi + 014h]
fmul dword ptr ds:[unk_858b90]
fld dword ptr [edi + 018h]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 048h]
je short loc_6e2819
add eax, 030h
jmp short loc_6e281c
loc_6e2819:
lea eax, [esi + 4]
loc_6e281c:
fld dword ptr [eax]
fsub st(0), st(2)
fstp dword ptr [esp + 034h]
fld dword ptr [eax + 4]
fsub st(0), st(1)
fstp dword ptr [esp + 038h]
fstp st(0)
fstp st(0)
fld dword ptr [eax + 8]
mov al, byte ptr [esp + 010h]
test al, al
fsub dword ptr [esp + 048h]
fstp dword ptr [esp + 03Ch]
jne short loc_6e2850
mov al, byte ptr [esp + 011h]
test al, al
je near ptr loc_6e28ef
loc_6e2850:
fld dword ptr [esi + 04A0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6e28ef
test byte ptr [esi + 0428h], 020h
jne short loc_6e28ef
mov eax, dword ptr [esi + 0460h]
test eax, eax
je short loc_6e28ef
fld dword ptr [edi + 010h]
mov ecx, dword ptr ds:[unk_8d3694]
mov edx, dword ptr ds:[unk_8d3690]
fchs
mov eax, dword ptr ds:[unk_8d368c]
fstp dword ptr [esp + 040h]
fld dword ptr [edi + 014h]
push esi
push 0
fchs
push 0
push ecx
push edx
mov edx, dword ptr [esp + 054h]
push eax
push 041200000h
fstp dword ptr [esp + 060h]
fld dword ptr [edi + 018h]
mov eax, dword ptr [esp + 060h]
sub esp, 0Ch
fchs
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 070h]
mov edx, dword ptr [esp + 070h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 060h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 070h]
mov dword ptr [eax + 4], edx
push 1
mov dword ptr [eax + 8], ecx
call near ptr _ZN12CPointLights8AddLightEh7CVectorS0_ffffhbP7CEntity
add esp, 038h
loc_6e28ef:
pop edi
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
