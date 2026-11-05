.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_TRAFFICLIGHTS:byte
extern _Pi:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _miDoublestreetlight1:byte
extern _miLamppost1:byte
extern _miLamppost2:byte
extern _miLamppost3:byte
extern _minusPi:byte
extern _twoPi:byte
extern dummy_4212C0:near
extern fZero:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858fb0:byte
public sub_426bc0
public loc_426bec
public loc_426c01
public loc_426c16
public loc_426c33
public loc_426c50
public loc_426c6c
public loc_426c74
public loc_426c81
public loc_426cac
public loc_426cc9
public loc_426cfa
public loc_426d14
public loc_426d3d
public loc_426d50
public loc_426d53
public loc_426dc0
public loc_426dd3
public loc_426de0
public loc_426df3
public loc_426e02
public loc_426e32
public loc_426e47
public loc_426e60
public loc_426e73
public loc_426e80
public loc_426e93
public loc_426ea2
public loc_426ec2
public loc_426edc
public loc_426ede
.text segment byte public use32 'CODE'
sub_426bc0:
movzx ecx, word ptr ds:[MI_TRAFFICLIGHTS]
sub esp, 01Ch
push esi
mov esi, dword ptr [esp + 024h]
movsx eax, word ptr [esi + 022h]
cmp eax, ecx
jne short loc_426bec
mov dword ptr [esp + 8], 0403D3F7Dh
mov dword ptr [esp + 0Ch], 03E16872Bh
jmp near ptr loc_426c74
loc_426bec:
movzx edx, word ptr ds:[_miLamppost1]
cmp eax, edx
jne short loc_426c01
mov dword ptr [esp + 8], 03F3E76C9h
jmp short loc_426c6c
loc_426c01:
movzx ecx, word ptr ds:[_miLamppost2]
cmp eax, ecx
jne short loc_426c16
mov dword ptr [esp + 8], 03D3020C5h
jmp short loc_426c6c
loc_426c16:
movzx edx, word ptr ds:[_miLamppost3]
cmp eax, edx
jne short loc_426c33
mov dword ptr [esp + 8], 03F924DD3h
mov dword ptr [esp + 0Ch], 03E147AE1h
jmp short loc_426c74
loc_426c33:
movzx ecx, word ptr ds:[_miDoublestreetlight1]
cmp eax, ecx
jne short loc_426c50
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0BD449BA6h
jmp short loc_426c74
loc_426c50:
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
call near ptr dummy_4212C0
test eax, eax
je near ptr loc_426ede
mov dword ptr [esp + 8], 0
loc_426c6c:
mov dword ptr [esp + 0Ch], 0
loc_426c74:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_426c81
lea eax, [esi + 4]
loc_426c81:
test ecx, ecx
mov edx, dword ptr [eax]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
jne short loc_426cac
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_426cac:
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
mov edi, eax
jne short loc_426cc9
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_426cc9:
fld dword ptr [esp + 010h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fmul dword ptr [edi + 010h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [eax]
faddp st(1), st(0)
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
jne short loc_426cfa
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_426cfa:
mov edi, dword ptr [esi + 014h]
test edi, edi
jne short loc_426d14
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_426d14:
mov edx, dword ptr [esi + 014h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [edx + 4]
mov esi, dword ptr [esp + 02Ch]
fld dword ptr [esp + 010h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fmul dword ptr [edi + 014h]
pop edi
lea ecx, [eax + 030h]
faddp st(1), st(0)
fadd dword ptr [esp + 018h]
jne short loc_426d3d
lea ecx, [esi + 4]
loc_426d3d:
test eax, eax
fld dword ptr [esp + 014h]
fsub dword ptr [ecx]
fstp dword ptr [esp + 4]
je short loc_426d50
add eax, 030h
jmp short loc_426d53
loc_426d50:
lea eax, [esi + 4]
loc_426d53:
fsub dword ptr [eax + 4]
mov ecx, dword ptr [esp + 4]
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
push eax
push ecx
call near ptr _ZN8CGeneral11GetATanOfXYEff
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
add esp, 8
fld dword ptr [ecx + 0Ch]
mov ecx, dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858fb0]
fadd dword ptr ds:[unk_858c24]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 4]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fsqrt
fxch st(1)
fxch st(1)
fdivp st(1), st(0)
fstp dword ptr [esp + 024h]
fld st(0)
fsub dword ptr [ecx]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_426dd3
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_426dc0:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_426dc0
loc_426dd3:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_426df3
loc_426de0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_426de0
loc_426df3:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_426e02
fchs
loc_426e02:
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 024h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_426e47
fld dword ptr [esp + 024h]
fsubr st(0), st(1)
fst dword ptr [ecx]
fcomp dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_426e47
fld dword ptr [ecx]
loc_426e32:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_426e32
fstp dword ptr [ecx]
loc_426e47:
mov ecx, dword ptr [esp + 030h]
fld st(0)
fsub dword ptr [ecx]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_426e73
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_426e60:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_426e60
loc_426e73:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_426e93
loc_426e80:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_426e80
loc_426e93:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_426ea2
fchs
loc_426ea2:
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_426edc
fadd dword ptr [esp + 024h]
fst dword ptr [ecx]
fcomp dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_426ede
fld dword ptr [ecx]
loc_426ec2:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_426ec2
fstp dword ptr [ecx]
pop esi
add esp, 01Ch
ret
loc_426edc:
fstp st(0)
loc_426ede:
pop esi
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
