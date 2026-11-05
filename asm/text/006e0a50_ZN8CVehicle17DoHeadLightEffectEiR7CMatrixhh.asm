.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN7CVector15NormaliseAndMagEv:near
extern _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern fOne:byte
extern fTrainPlaneLODDistance:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern sniperZoomValue:byte
extern unk_858a10:byte
extern unk_858a20:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c20:byte
extern unk_858c24:byte
extern unk_862d6c:byte
extern unk_862e1c:byte
extern unk_863b34:byte
extern unk_871fd8:byte
extern unk_8d3684:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f081:byte
extern unk_b6f118:byte
extern unk_b6f1a8:byte
public _ZN8CVehicle17DoHeadLightEffectEiR7CMatrixhh
public loc_6e0ac5
public loc_6e0ae9
public loc_6e0b01
public loc_6e0b53
public loc_6e0b66
public loc_6e0c20
public loc_6e0c4b
public loc_6e0c93
public loc_6e0c9f
public loc_6e0cbc
public loc_6e0d09
public loc_6e0d63
public loc_6e0d71
public loc_6e0d98
public loc_6e0dab
public loc_6e0dff
public loc_6e0e05
.text segment byte public use32 'CODE'
_ZN8CVehicle17DoHeadLightEffectEiR7CMatrixhh:
sub esp, 024h
push ebx
mov ebx, dword ptr [esp + 02Ch]
cmp ebx, 1
push esi
mov esi, ecx
movsx eax, word ptr [esi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 05Ch]
lea ecx, [ebx + ebx*2]
lea eax, [edx + ecx*8]
mov ecx, dword ptr [eax]
mov dword ptr [esp + 8], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 0Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], eax
jne short loc_6e0ac5
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6e0ac5
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6e0ac5
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6e0ac5
pop esi
xor al, al
pop ebx
add esp, 024h
ret 010h
loc_6e0ac5:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6e0ae9
add eax, 010h
mov ecx, dword ptr [eax]
mov dword ptr [esp + 014h], ecx
fld dword ptr [esp + 014h]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], eax
jmp short loc_6e0b01
loc_6e0ae9:
fld dword ptr [esi + 010h]
mov dword ptr [esp + 01Ch], 0
fsin
fchs
fld dword ptr [esi + 010h]
fcos
fstp dword ptr [esp + 018h]
loc_6e0b01:
fmul dword ptr ds:[g_blendDistInv_]
mov al, byte ptr [esp + 038h]
test al, al
fld dword ptr [esp + 018h]
fmul dword ptr ds:[g_blendDistInv_]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[g_blendDistInv_]
fstp dword ptr [esp + 028h]
fxch st(1)
fadd dword ptr [esp + 8]
fstp dword ptr [esp + 014h]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 01Ch]
jne short loc_6e0b53
fld dword ptr [esp + 8]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
loc_6e0b53:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
push ebp
push edi
lea ebp, [eax + 030h]
jne short loc_6e0b66
mov ebp, offset unk_b6f02c
loc_6e0b66:
mov edi, dword ptr [esp + 03Ch]
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 02Ch]
push edi
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [ebp + 8]
fsub dword ptr [eax + 8]
add esp, 0Ch
fld dword ptr [ebp + 4]
lea ecx, [esp + 010h]
fsub dword ptr [eax + 4]
fld dword ptr [ebp]
fsub dword ptr [eax]
fstp dword ptr [esp + 010h]
fstp dword ptr [esp + 014h]
fstp dword ptr [esp + 018h]
call near ptr _ZN7CVector15NormaliseAndMagEv
movzx eax, byte ptr [esp + 040h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 018h]
lea ebp, [eax + ebx*2]
fmul dword ptr [edi + 018h]
add ebp, esi
fld dword ptr [esp + 014h]
fmul dword ptr [edi + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [edi + 010h]
lea edi, [eax + ebx*2 + 4]
mov al, byte ptr [esp + 044h]
add edi, esi
test al, al
faddp st(1), st(0)
fstp dword ptr [esp + 038h]
jne near ptr loc_6e0e05
fld dword ptr [esp + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6e0dff
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 010h
jne short loc_6e0c20
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je near ptr loc_6e0dff
loc_6e0c20:
fld dword ptr [esp + 038h]
mov ebx, dword ptr [esi + 0594h]
cmp ebx, 6
fsqrt
fstp dword ptr [esp + 038h]
fld dword ptr ds:[unk_858c20]
jne short loc_6e0c4b
cmp word ptr [esi + 022h], 01C1h
je short loc_6e0c4b
fstp st(0)
fld dword ptr ds:[unk_862e1c]
loc_6e0c4b:
fld dword ptr [esp + 038h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne near ptr loc_6e0d09
fld dword ptr [esp + 03Ch]
fcomp dword ptr ds:[unk_858a10]
fnstsw ax
test ah, 5
jp near ptr loc_6e0d09
mov ecx, dword ptr [esi + 0384h]
test dword ptr [ecx + 0D0h], 0400000h
je short loc_6e0c93
mov eax, 096h
mov ecx, eax
mov edx, 0C3h
jmp short loc_6e0c9f
loc_6e0c93:
mov eax, 0A0h
mov ecx, eax
mov edx, 08Ch
loc_6e0c9f:
cmp ebx, 6
mov dword ptr [esp + 040h], 03D99999Ah
jne short loc_6e0cbc
cmp word ptr [esi + 022h], 01C1h
je short loc_6e0cbc
mov dword ptr [esp + 040h], 03E99999Ah
loc_6e0cbc:
mov ebx, dword ptr [esp + 038h]
fld dword ptr ds:[unk_b6f118]
push 0
fmul dword ptr ds:[fTrainPlaneLODDistance]
push 0
push 041700000h
push 0
push 03E99999Ah
push 0
push ebx
mov ebx, dword ptr [esp + 05Ch]
push 0
push 0
push 0
push 0
push 4
push ecx
fstp dword ptr [esp]
push ebx
lea ebx, [esp + 054h]
push ebx
push 0FFh
push edx
push eax
push ecx
push esi
push edi
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
add esp, 054h
loc_6e0d09:
fld dword ptr [esp + 038h]
mov eax, dword ptr [esi + 0594h]
cmp eax, 6
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[unk_858c24]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_862d6c]
fsubr dword ptr ds:[fOne]
fmul dword ptr ds:[unk_8d3684]
fmul dword ptr [esp + 038h]
fstp dword ptr [esp + 040h]
jne short loc_6e0d71
cmp word ptr [esi + 022h], 01C1h
je short loc_6e0d71
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6e0d63
fstp st(0)
fld dword ptr ds:[fOne]
loc_6e0d63:
fld dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 040h]
loc_6e0d71:
mov edx, dword ptr [esi + 0384h]
test dword ptr [edx + 0D0h], 0400000h
je short loc_6e0d98
fld dword ptr ds:[unk_858a20]
fmul st(0), st(1)
call near ptr __ftol2
fmul dword ptr ds:[sniperZoomValue]
jmp short loc_6e0dab
loc_6e0d98:
fld dword ptr ds:[unk_863b34]
fmul st(0), st(1)
call near ptr __ftol2
fmul dword ptr ds:[unk_871fd8]
loc_6e0dab:
mov edi, eax
call near ptr __ftol2
fld dword ptr ds:[unk_b6f118]
mov ecx, dword ptr [esp + 038h]
fmul dword ptr ds:[fTrainPlaneLODDistance]
push 0
push 0
push 041700000h
push 0
mov edx, dword ptr [esp + 050h]
push 03F000000h
push 0
push ecx
push 0
push 0
push 1
push 0
push 1
push ecx
fstp dword ptr [esp]
push edx
lea ecx, [esp + 054h]
push ecx
push 080h
push eax
push edi
push edi
push esi
push ebp
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
add esp, 054h
loc_6e0dff:
mov al, byte ptr [esp + 044h]
test al, al
loc_6e0e05:
pop edi
pop ebp
pop esi
sete al
pop ebx
add esp, 024h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
