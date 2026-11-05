.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwV3dNormalize:near
extern _Z11RenderBeginP8RwRasterP11RwMatrixTagj:near
extern _Z11RwV3dLengthPK5RwV3d:near
extern _Z12RenderAddTrifffffffffffffffiiiiiiiiiiii:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z9RenderEndv:near
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN10FxSystem_c18GetCompositeMatrixEP11RwMatrixTag:near
extern _ZN11FxManager_c16FxRwMatrixCreateEv:near
extern _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag:near
extern _ZN11FxPrtMult_cC2Ev:near
extern _ZN13FxEmitterBP_c14RenderHeatHazeEP8RwCamerajf:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6List_c11GetNumItemsEv:near
extern __ftol2:near
extern _rand:near
extern fOne:byte
extern fZero:byte
extern g_fxMan:byte
extern pSmokehugeFx:byte
extern sniperZoomValue:byte
extern sub_4a1780:near
extern sub_4a4a80:near
extern unk_858b38:byte
extern unk_858b88:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_858c7c:byte
extern unk_859a3c:byte
extern unk_859e2c:byte
extern unk_85a7bc:byte
extern unk_8a6230:byte
extern unk_8a6234:byte
extern unk_a9af38:byte
extern unk_b6fa14:byte
extern unk_b6fa18:byte
extern unk_b6fa1c:byte
public _ZN13FxEmitterBP_c6RenderEP8RwCamerajfh
public loc_4a2c60
public loc_4a2c70
public loc_4a2c72
public loc_4a2cb3
public loc_4a2cb7
public loc_4a2cde
public loc_4a2d55
public loc_4a2d77
public loc_4a2da8
public loc_4a2db0
public loc_4a2ded
public loc_4a2e06
public loc_4a2ec8
public loc_4a2eee
public loc_4a2f1d
public loc_4a2f43
public loc_4a2f72
public loc_4a2f98
public loc_4a3049
public loc_4a322f
public loc_4a32a1
public loc_4a32f6
public loc_4a330a
public loc_4a3402
public loc_4a3470
public loc_4a3491
public loc_4a35a4
public loc_4a35e2
public loc_4a3604
public loc_4a361b
public loc_4a3630
public loc_4a3646
public loc_4a3660
public loc_4a3676
public loc_4a36ea
public loc_4a3715
public loc_4a37c0
public loc_4a38a9
public loc_4a3909
public loc_4a3922
public loc_4a3939
public loc_4a3952
public loc_4a396b
public loc_4a3982
public loc_4a39a2
public loc_4a39c2
public loc_4a39dc
public loc_4a39fc
public loc_4a3a2e
public loc_4a3a4d
public loc_4a3a87
public loc_4a3ab8
public loc_4a3ac3
public loc_4a3ada
public loc_4a3ae5
public loc_4a3afc
public loc_4a3b07
public loc_4a3b1e
public loc_4a3b2d
public loc_4a3b31
public loc_4a3b53
public loc_4a3b7d
public loc_4a3e87
public loc_4a3e8c
.text segment byte public use32 'CODE'
_ZN13FxEmitterBP_c6RenderEP8RwCamerajfh:
sub esp, 01E8h
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 02Ch]
xor eax, eax
test ecx, ecx
push edi
mov dword ptr [esp + 050h], esi
jle short loc_4a2c70
mov edx, dword ptr [esi + 030h]
mov edi, 04008h
loc_4a2c60:
mov ebx, dword ptr [edx]
cmp word ptr [ebx + 4], di
je short loc_4a2cb3
inc eax
add edx, 4
cmp eax, ecx
jl short loc_4a2c60
loc_4a2c70:
xor al, al
loc_4a2c72:
mov cl, byte ptr [esp + 0204h]
test cl, cl
je short loc_4a2cb7
mov al, byte ptr [esi + 03Dh]
test al, al
je near ptr loc_4a3e8c
mov eax, dword ptr [esp + 0200h]
mov ecx, dword ptr [esp + 01FCh]
mov edx, dword ptr [esp + 01F8h]
push eax
push ecx
push edx
mov ecx, esi
call near ptr _ZN13FxEmitterBP_c14RenderHeatHazeEP8RwCamerajf
pop edi
pop esi
pop ebx
add esp, 01E8h
ret 010h
loc_4a2cb3:
mov al, 1
jmp short loc_4a2c72
loc_4a2cb7:
test al, al
je short loc_4a2cde
lea ecx, [esi + 020h]
call near ptr _ZN6List_c11GetNumItemsEv
test eax, eax
jle near ptr loc_4a3e8c
pop edi
pop esi
mov byte ptr ds:[unk_a9af38], 1
pop ebx
add esp, 01E8h
ret 010h
loc_4a2cde:
lea ebx, [esi + 020h]
mov ecx, ebx
call near ptr _ZN6List_c11GetNumItemsEv
test eax, eax
je near ptr loc_4a3e8c
mov eax, dword ptr [esi + 0Ch]
mov edi, dword ptr [eax]
mov ecx, ebx
mov dword ptr [esp + 08Ch], edi
call near ptr _ZN6List_c11GetNumItemsEv
test eax, eax
je near ptr loc_4a3e8c
movzx ecx, byte ptr [esi + 7]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 0Ch
call dword ptr [edx + 020h]
mov al, byte ptr [esi + 7]
add esp, 8
test al, al
je short loc_4a2d55
movsx eax, byte ptr [esi + 5]
mov ecx, dword ptr [eax*4 + unk_8a6230]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 0Ah
call dword ptr [edx + 020h]
movsx eax, byte ptr [esi + 6]
mov ecx, dword ptr [eax*4 + unk_8a6230]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 0Bh
call dword ptr [edx + 020h]
jmp short loc_4a2d77
loc_4a2d55:
mov eax, dword ptr ds:[unk_8a6234]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[unk_8a6230]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 0Bh
call dword ptr [eax + 020h]
loc_4a2d77:
add esp, 010h
push 1
push 0
push edi
call near ptr _Z11RenderBeginP8RwRasterP11RwMatrixTagj
mov ecx, dword ptr [esp + 0204h]
mov edi, dword ptr [ecx + 4]
mov ebx, dword ptr [ebx]
add edi, 010h
add esp, 0Ch
test ebx, ebx
mov dword ptr [esp + 09Ch], edi
je near ptr loc_4a3e87
push ebp
jmp short loc_4a2db0
loc_4a2da8:
mov edi, dword ptr [esp + 0A0h]
nop
loc_4a2db0:
mov al, byte ptr [ebx + 037h]
test al, al
je short loc_4a2ded
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov ecx, dword ptr [ebx + 028h]
mov ebp, eax
push ebp
call near ptr _ZN10FxSystem_c18GetCompositeMatrixEP11RwMatrixTag
push ebp
push 1
lea esi, [ebx + 010h]
lea edx, [esp + 050h]
push esi
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 010h
push ebp
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
jmp short loc_4a2e06
loc_4a2ded:
lea esi, [ebx + 010h]
mov eax, esi
mov ecx, dword ptr [eax]
mov dword ptr [esp + 048h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 04Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 050h], eax
loc_4a2e06:
fld dword ptr [ebx + 0Ch]
mov eax, dword ptr [ebx + 028h]
fdiv dword ptr [ebx + 8]
mov edx, dword ptr [eax + 8]
lea ecx, [esp + 0118h]
push ecx
mov ecx, dword ptr [edx + 0Ch]
mov edx, dword ptr [eax + 054h]
push 0
push ecx
push 0
push ecx
mov ecx, dword ptr [esp + 068h]
add ecx, 02Ch
fstp dword ptr [esp]
push edx
call near ptr sub_4a4a80
cmp byte ptr [esp + 0193h], 0FFh
jle near ptr loc_4a3049
fld dword ptr [esp + 01B0h]
mov eax, dword ptr [esp + 01B0h]
fchs
mov dword ptr [esp + 0114h], eax
fstp dword ptr [esp + 034h]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
lea ecx, [esp + 0B0h]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 0114h]
fsub dword ptr [esp + 034h]
fmulp st(1), st(0)
fadd dword ptr [esp + 034h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 014h]
call near ptr _ZN11FxPrtMult_cC2Ev
fld dword ptr [esp + 01A0h]
fmul dword ptr ds:[unk_859a3c]
fadd dword ptr [esp + 014h]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4a2ec8
fstp st(0)
mov dword ptr [esp + 0B0h], 03F800000h
jmp short loc_4a2eee
loc_4a2ec8:
fstp dword ptr [esp + 0B0h]
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 0B0h]
fnstsw ax
test ah, 041h
jne short loc_4a2eee
mov dword ptr [esp + 0B0h], 0
loc_4a2eee:
fld dword ptr [esp + 01A4h]
fmul dword ptr ds:[unk_859a3c]
fadd dword ptr [esp + 014h]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4a2f1d
fstp st(0)
mov dword ptr [esp + 0B4h], 03F800000h
jmp short loc_4a2f43
loc_4a2f1d:
fstp dword ptr [esp + 0B4h]
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 0B4h]
fnstsw ax
test ah, 041h
jne short loc_4a2f43
mov dword ptr [esp + 0B4h], 0
loc_4a2f43:
fld dword ptr [esp + 01A8h]
fmul dword ptr ds:[unk_859a3c]
fadd dword ptr [esp + 014h]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4a2f72
fstp st(0)
mov dword ptr [esp + 0B8h], 03F800000h
jmp short loc_4a2f98
loc_4a2f72:
fstp dword ptr [esp + 0B8h]
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 0B8h]
fnstsw ax
test ah, 041h
jne short loc_4a2f98
mov dword ptr [esp + 0B8h], 0
loc_4a2f98:
mov ecx, dword ptr [esp + 01B4h]
fld dword ptr [esp + 01ACh]
mov edx, dword ptr [esp + 01B8h]
fmul dword ptr ds:[unk_859a3c]
push 0
push 03F19999Ah
mov dword ptr [esp + 0C8h], ecx
fstp dword ptr [esp + 0C4h]
push 03F99999Ah
mov eax, esi
mov ecx, dword ptr [eax]
push 0BF800000h
mov dword ptr [esp + 01E4h], ecx
mov dword ptr [esp + 0D8h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 0C0h]
push ecx
mov ecx, dword ptr ds:[pSmokehugeFx]
mov dword ptr [esp + 01ECh], edx
push 0
lea edx, [esp + 01D4h]
mov dword ptr [esp + 01F4h], eax
push edx
lea eax, [esp + 01F0h]
push eax
mov dword ptr [esp + 0E4h], 03F800000h
mov dword ptr [esp + 01DCh], 0
mov dword ptr [esp + 01E0h], 0
mov dword ptr [esp + 01E4h], 0
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
loc_4a3049:
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov ebp, eax
mov ecx, dword ptr [ebp + 0Ch]
mov eax, 03F800000h
mov dword ptr [ebp + 028h], eax
mov dword ptr [ebp + 014h], eax
mov dword ptr [ebp], eax
xor eax, eax
or ecx, 020003h
mov dword ptr [ebp + 010h], eax
mov dword ptr [ebp + 8], eax
mov dword ptr [ebp + 4], eax
mov dword ptr [ebp + 024h], eax
mov dword ptr [ebp + 020h], eax
mov dword ptr [ebp + 018h], eax
mov dword ptr [ebp + 038h], eax
mov dword ptr [ebp + 034h], eax
mov dword ptr [ebp + 030h], eax
mov dword ptr [ebp + 0Ch], ecx
mov ecx, dword ptr [esp + 0144h]
cmp ecx, eax
jle near ptr loc_4a3402
cmp ecx, 2
mov ecx, esi
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
jne near ptr loc_4a322f
mov dword ptr [esp + 0F0h], edx
fld dword ptr [esp + 0F0h]
fsub dword ptr [edi + 030h]
mov dword ptr [esp + 0F4h], eax
fld dword ptr [esp + 0F4h]
mov dword ptr [esp + 0F8h], ecx
fsub dword ptr [edi + 034h]
mov edx, esi
mov eax, dword ptr [edx]
fld dword ptr [esp + 0F8h]
fsub dword ptr [edi + 038h]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 0E4h], eax
fstp dword ptr [esp + 01F4h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 0E8h], ecx
fmul dword ptr ds:[unk_858b38]
lea eax, [ebx + 01Ch]
mov ecx, dword ptr [eax]
mov dword ptr [esp + 0ECh], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0CCh], ecx
fld dword ptr [esp + 0CCh]
fmul st(0), st(1)
mov dword ptr [esp + 0D0h], edx
fld dword ptr [esp + 0D0h]
fmul st(0), st(2)
mov dword ptr [esp + 0D4h], eax
fstp dword ptr [esp + 01CCh]
fld dword ptr [esp + 0D4h]
fmul st(0), st(2)
fstp dword ptr [esp + 01D0h]
fld dword ptr [esp + 0E4h]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 0E8h]
fsub dword ptr [esp + 01CCh]
fld dword ptr [esp + 0ECh]
fsub dword ptr [esp + 01D0h]
fstp dword ptr [esp + 0110h]
fxch st(1)
fsub dword ptr ds:[unk_b6fa14]
fstp dword ptr [esp + 0108h]
fsub dword ptr ds:[unk_b6fa18]
fld dword ptr [esp + 0110h]
fsub dword ptr ds:[unk_b6fa1c]
fstp dword ptr [esp + 0110h]
fxch st(2)
fsub dword ptr [esp + 0108h]
fstp dword ptr [esp + 01E0h]
fsub st(0), st(1)
fxch st(1)
fstp st(0)
fld dword ptr [esp + 01F4h]
fsub dword ptr [esp + 0110h]
fld dword ptr [esp + 01E0h]
fmul dword ptr [esp + 0148h]
fstp dword ptr [esp + 0D8h]
mov ecx, dword ptr [esp + 0D8h]
fxch st(1)
mov dword ptr [esp + 058h], ecx
fmul dword ptr [esp + 0148h]
fstp dword ptr [esp + 0DCh]
mov edx, dword ptr [esp + 0DCh]
fmul dword ptr [esp + 0148h]
mov dword ptr [esp + 05Ch], edx
fstp dword ptr [esp + 0E0h]
mov eax, dword ptr [esp + 0E0h]
mov dword ptr [esp + 060h], eax
jmp short loc_4a32a1
loc_4a322f:
fld dword ptr [esp + 0148h]
mov dword ptr [esp + 0A4h], edx
fmul dword ptr [ebx + 01Ch]
mov dword ptr [esp + 0A8h], eax
mov dword ptr [esp + 0ACh], ecx
fsubr dword ptr [esp + 0A4h]
fld dword ptr [esp + 0148h]
fmul dword ptr [ebx + 020h]
fsubr dword ptr [esp + 0A8h]
fld dword ptr [esp + 0148h]
fmul dword ptr [ebx + 024h]
fsubr dword ptr [esp + 0ACh]
fstp dword ptr [esp + 0ACh]
fld dword ptr [esi]
fsub st(0), st(2)
fstp dword ptr [esp + 058h]
fld dword ptr [ebx + 014h]
fsub st(0), st(1)
fstp dword ptr [esp + 05Ch]
fstp st(0)
fstp st(0)
fld dword ptr [ebx + 018h]
fsub dword ptr [esp + 0ACh]
fstp dword ptr [esp + 060h]
loc_4a32a1:
fld dword ptr [esp + 058h]
mov eax, dword ptr [esp + 05Ch]
fcomp dword ptr ds:[fZero]
mov edx, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 060h]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 018h], edx
fnstsw ax
mov dword ptr [esp + 020h], ecx
test ah, 044h
jp short loc_4a32f6
fld dword ptr [esp + 05Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4a32f6
fld dword ptr [esp + 060h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4a32f6
mov dword ptr [esp + 020h], 03F800000h
jmp short loc_4a330a
loc_4a32f6:
lea edx, [esp + 018h]
push edx
lea eax, [esp + 01Ch]
push eax
call near ptr _RwV3dNormalize
fstp st(0)
add esp, 8
loc_4a330a:
fld dword ptr [edi + 030h]
lea ecx, [esp + 064h]
fsubr dword ptr [esi]
push ecx
lea edx, [esp + 068h]
fstp dword ptr [esp + 068h]
fld dword ptr [ebx + 014h]
push edx
fsub dword ptr [edi + 034h]
fstp dword ptr [esp + 070h]
fld dword ptr [ebx + 018h]
fsub dword ptr [edi + 038h]
fstp dword ptr [esp + 074h]
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [esp + 074h]
add esp, 8
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 068h]
fmul dword ptr [esp + 020h]
fsubp st(1), st(0)
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 064h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 06Ch]
fmul dword ptr [esp + 018h]
fsubp st(1), st(0)
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 068h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 064h]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fst dword ptr [esp + 030h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 020h]
fsubp st(1), st(0)
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 018h]
fsubp st(1), st(0)
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
fmul dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 02Ch]
mov eax, ebp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [esp + 018h]
lea eax, [ebp + 010h]
mov dword ptr [eax], edx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 040h]
fsubp st(1), st(0)
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 03Ch]
fstp dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
mov dword ptr [ebp + 020h], eax
mov dword ptr [ebp + 024h], ecx
mov dword ptr [ebp + 028h], edx
jmp near ptr loc_4a3604
loc_4a3402:
mov al, byte ptr [esp + 0191h]
test al, al
je near ptr loc_4a35a4
mov al, byte ptr [esp + 0192h]
test al, al
je short loc_4a3470
lea eax, [ebx + 01Ch]
mov ecx, dword ptr [eax]
mov dword ptr [esp + 018h], ecx
fld dword ptr [esp + 018h]
mov edx, dword ptr [eax + 4]
fcomp dword ptr ds:[fZero]
mov dword ptr [esp + 01Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 020h], eax
fnstsw ax
test ah, 044h
jp short loc_4a3491
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4a3491
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4a3491
mov dword ptr [esp + 020h], 03F800000h
jmp short loc_4a3491
loc_4a3470:
mov ecx, dword ptr [esp + 0194h]
mov edx, dword ptr [esp + 0198h]
mov eax, dword ptr [esp + 019Ch]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], eax
loc_4a3491:
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 01Ch]
push edx
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [edi + 030h]
lea eax, [esp + 078h]
fsubr dword ptr [esp + 050h]
push eax
lea ecx, [esp + 07Ch]
fstp dword ptr [esp + 07Ch]
fld dword ptr [edi + 034h]
push ecx
fsubr dword ptr [esp + 05Ch]
fstp dword ptr [esp + 084h]
fld dword ptr [edi + 038h]
fsubr dword ptr [esp + 060h]
fstp dword ptr [esp + 088h]
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [esp + 088h]
add esp, 010h
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 074h]
fmul dword ptr [esp + 020h]
fsubp st(1), st(0)
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 070h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 078h]
fmul dword ptr [esp + 018h]
fsubp st(1), st(0)
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 074h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 070h]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fst dword ptr [esp + 030h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 020h]
fsubp st(1), st(0)
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 018h]
fsubp st(1), st(0)
mov eax, dword ptr [esp + 028h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fmul dword ptr [esp + 018h]
mov edx, ebp
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 01Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov ecx, dword ptr [esp + 018h]
lea eax, [ebp + 010h]
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 03Ch]
fsubp st(1), st(0)
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 040h]
fstp dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 044h]
mov dword ptr [ebp + 020h], edx
mov dword ptr [ebp + 024h], eax
mov dword ptr [ebp + 028h], ecx
jmp short loc_4a3604
loc_4a35a4:
mov al, byte ptr [esp + 0190h]
test al, al
mov edi, ebp
mov ecx, 010h
je short loc_4a35e2
lea esi, [esp + 0150h]
rep movsd
mov edx, dword ptr [esp + 0170h]
mov eax, dword ptr [esp + 0174h]
mov ecx, dword ptr [esp + 0178h]
mov dword ptr [esp + 03Ch], edx
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 044h], ecx
jmp short loc_4a3604
loc_4a35e2:
mov eax, dword ptr [esp + 0A0h]
mov esi, eax
rep movsd
add eax, 020h
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 03Ch], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 040h], ecx
mov dword ptr [esp + 044h], edx
loc_4a3604:
mov al, byte ptr [ebx + 036h]
cmp al, 0FFh
je short loc_4a361b
movzx eax, al
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [ebx + 038h]
loc_4a361b:
fld dword ptr [ebx + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4a3646
fld dword ptr [ebx + 038h]
mov edi, edi
loc_4a3630:
fadd dword ptr ds:[unk_859e2c]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_4a3630
fstp dword ptr [ebx + 038h]
loc_4a3646:
fld dword ptr [ebx + 038h]
fcomp dword ptr ds:[unk_859e2c]
fnstsw ax
test ah, 1
jne short loc_4a3676
fld dword ptr [ebx + 038h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4a3660:
fsub dword ptr ds:[unk_859e2c]
fcom dword ptr ds:[unk_859e2c]
fnstsw ax
test ah, 1
je short loc_4a3660
fstp dword ptr [ebx + 038h]
loc_4a3676:
fld dword ptr [ebx + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4a36ea
fld dword ptr [ebx + 038h]
push ecx
fmul dword ptr ds:[unk_85a7bc]
lea ecx, [esp + 040h]
lea edx, [esp + 02Ch]
fstp dword ptr [esp]
push ecx
push ebp
push edx
call near ptr sub_4a1780
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 040h]
add esp, 010h
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 02Ch]
fsubp st(1), st(0)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 030h]
fsubp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 02Ch]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 028h]
fsubp st(1), st(0)
fstp dword ptr [esp + 020h]
jmp short loc_4a3715
loc_4a36ea:
mov eax, ebp
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [ebp + 010h]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [ebp + 014h]
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 01Ch], edx
mov eax, dword ptr [ebp + 018h]
mov dword ptr [esp + 020h], eax
loc_4a3715:
push ebp
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
movzx ecx, byte ptr [ebx + 032h]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fsub dword ptr ds:[unk_858b8c]
fmul dword ptr [esp + 012Ch]
fadd dword ptr [esp + 0124h]
fstp dword ptr [esp + 0124h]
movzx edx, byte ptr [ebx + 033h]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fsub dword ptr ds:[unk_858b8c]
fmul dword ptr [esp + 0130h]
fadd dword ptr [esp + 0128h]
fstp dword ptr [esp + 0128h]
mov al, byte ptr [ebx + 030h]
cmp al, 0FFh
jae short loc_4a37c0
movzx eax, al
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fmul dword ptr [esp + 0124h]
fstp dword ptr [esp + 0124h]
movzx ecx, byte ptr [ebx + 030h]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fmul dword ptr [esp + 0128h]
fstp dword ptr [esp + 0128h]
loc_4a37c0:
movzx edx, byte ptr [esp + 0118h]
movzx eax, byte ptr [esp + 0119h]
movzx ecx, byte ptr [esp + 011Ah]
mov dword ptr [esp + 010h], edx
movzx edx, byte ptr [esp + 011Bh]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 0120h]
cmp eax, 1
fstp dword ptr [esp + 024h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ecx
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 034h]
jne near ptr loc_4a38a9
movzx eax, byte ptr [esp + 011Ch]
movzx ecx, byte ptr [ebx + 032h]
movzx edx, byte ptr [esp + 011Dh]
mov dword ptr [esp + 010h], eax
movzx eax, byte ptr [ebx + 033h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ecx
movzx ecx, byte ptr [esp + 011Eh]
fsub dword ptr [esp + 024h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_859a3c]
movzx edx, byte ptr [ebx + 034h]
fmulp st(1), st(0)
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
fsub dword ptr [esp + 014h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ecx
fmul dword ptr ds:[unk_859a3c]
fmulp st(1), st(0)
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fsub st(0), st(1)
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fmulp st(1), st(0)
faddp st(1), st(0)
jmp near ptr loc_4a3982
loc_4a38a9:
cmp eax, 2
jne near ptr loc_4a3982
movzx eax, byte ptr [ebx + 032h]
movzx ecx, byte ptr [esp + 011Fh]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ecx
fmul dword ptr ds:[unk_858b88]
fsub dword ptr ds:[fOne]
fimul dword ptr [esp + 010h]
fld dword ptr [esp + 024h]
fadd st(0), st(1)
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 014h]
fadd st(0), st(1)
fstp dword ptr [esp + 014h]
faddp st(1), st(0)
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne short loc_4a3909
mov dword ptr [esp + 024h], 0
loc_4a3909:
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_4a3922
mov dword ptr [esp + 014h], 0
loc_4a3922:
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4a3939
fstp st(0)
fld dword ptr ds:[fZero]
loc_4a3939:
fld dword ptr ds:[sniperZoomValue]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_4a3952
mov dword ptr [esp + 024h], 0437F0000h
loc_4a3952:
fld dword ptr ds:[sniperZoomValue]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_4a396b
mov dword ptr [esp + 014h], 0437F0000h
loc_4a396b:
fld dword ptr ds:[sniperZoomValue]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4a3982
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_4a3982:
mov al, byte ptr [ebx + 02Ch]
cmp al, 0FFh
jae short loc_4a39a2
movzx edx, al
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fmul dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
loc_4a39a2:
mov al, byte ptr [ebx + 02Dh]
cmp al, 0FFh
jae short loc_4a39c2
movzx eax, al
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
loc_4a39c2:
mov al, byte ptr [ebx + 02Eh]
cmp al, 0FFh
jae short loc_4a39dc
movzx ecx, al
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fmulp st(1), st(0)
loc_4a39dc:
mov al, byte ptr [ebx + 02Fh]
cmp al, 0FFh
jae short loc_4a39fc
movzx edx, al
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fmul dword ptr [esp + 034h]
fstp dword ptr [esp + 034h]
loc_4a39fc:
mov al, byte ptr [esp + 014Fh]
test al, al
je short loc_4a3a2e
fld dword ptr [esp + 024h]
call near ptr __ftol2
fld dword ptr [esp + 014h]
mov byte ptr [esp + 0118h], al
call near ptr __ftol2
mov byte ptr [esp + 0119h], al
call near ptr __ftol2
jmp short loc_4a3a87
loc_4a3a2e:
mov al, byte ptr [ebx + 035h]
cmp al, 064h
ja short loc_4a3a4d
movzx eax, al
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esp + 0204h]
loc_4a3a4d:
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 0204h]
call near ptr __ftol2
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 0204h]
mov byte ptr [esp + 0118h], al
call near ptr __ftol2
fmul dword ptr [esp + 0204h]
mov byte ptr [esp + 0119h], al
call near ptr __ftol2
loc_4a3a87:
fld dword ptr [esp + 034h]
mov byte ptr [esp + 011Ah], al
call near ptr __ftol2
mov byte ptr [esp + 011Bh], al
mov al, byte ptr [esp + 014Ch]
test al, al
je short loc_4a3b1e
mov al, byte ptr [esp + 014Dh]
cmp al, 1
jne short loc_4a3ac3
mov ecx, dword ptr [esp + 054h]
loc_4a3ab8:
mov edx, dword ptr [ecx + 0Ch]
mov esi, dword ptr [edx]
mov dword ptr [esp + 038h], esi
jmp short loc_4a3b31
loc_4a3ac3:
cmp al, 2
jne short loc_4a3ae5
mov ecx, dword ptr [esp + 054h]
mov eax, dword ptr [ecx + 010h]
test eax, eax
je short loc_4a3ada
mov esi, dword ptr [eax]
mov dword ptr [esp + 038h], esi
jmp short loc_4a3b31
loc_4a3ada:
mov eax, dword ptr [ecx + 0Ch]
mov esi, dword ptr [eax]
mov dword ptr [esp + 038h], esi
jmp short loc_4a3b31
loc_4a3ae5:
cmp al, 3
jne short loc_4a3b07
mov ecx, dword ptr [esp + 054h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_4a3afc
mov esi, dword ptr [eax]
mov dword ptr [esp + 038h], esi
jmp short loc_4a3b31
loc_4a3afc:
mov ecx, dword ptr [ecx + 0Ch]
mov esi, dword ptr [ecx]
mov dword ptr [esp + 038h], esi
jmp short loc_4a3b31
loc_4a3b07:
cmp al, 4
jne short loc_4a3b2d
mov ecx, dword ptr [esp + 054h]
mov eax, dword ptr [ecx + 018h]
test eax, eax
je short loc_4a3ab8
mov esi, dword ptr [eax]
mov dword ptr [esp + 038h], esi
jmp short loc_4a3b31
loc_4a3b1e:
mov eax, dword ptr [esp + 054h]
mov ecx, dword ptr [eax + 0Ch]
mov esi, dword ptr [ecx]
mov dword ptr [esp + 038h], esi
jmp short loc_4a3b31
loc_4a3b2d:
mov esi, dword ptr [esp + 038h]
loc_4a3b31:
cmp dword ptr [esp + 090h], esi
je short loc_4a3b53
call near ptr _Z9RenderEndv
push 1
push 0
push esi
mov dword ptr [esp + 09Ch], esi
call near ptr _Z11RenderBeginP8RwRasterP11RwMatrixTagj
add esp, 0Ch
loc_4a3b53:
mov eax, dword ptr [esp + 0144h]
test eax, eax
jle short loc_4a3b7d
lea edx, [esp + 058h]
push edx
call near ptr _Z11RwV3dLengthPK5RwV3d
fstp dword ptr [esp + 0138h]
add esp, 4
mov dword ptr [esp + 0138h], 0
loc_4a3b7d:
fld dword ptr [esp + 0134h]
movzx eax, byte ptr [esp + 011Bh]
fmul dword ptr [esp + 0128h]
movzx ecx, byte ptr [esp + 011Ah]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
movzx edx, byte ptr [esp + 0119h]
fld st(1)
fmul dword ptr [esp + 01Ch]
fxch st(2)
movzx esi, byte ptr [esp + 0118h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 0138h]
fmul dword ptr [esp + 0128h]
push eax
fld dword ptr [esp + 01Ch]
push ecx
push edx
fmul st(0), st(1)
push esi
push eax
fstp dword ptr [esp + 0A8h]
push ecx
fld dword ptr [esp + 034h]
push edx
fmul st(0), st(1)
push esi
push eax
fstp dword ptr [esp + 0BCh]
fmul dword ptr [esp + 044h]
push ecx
fstp dword ptr [esp + 0C4h]
fld dword ptr [esp + 0164h]
fmul dword ptr [esp + 014Ch]
fld dword ptr [esp + 050h]
fmul st(0), st(1)
fstp dword ptr [esp + 0ACh]
fld dword ptr [esp + 054h]
fmul st(0), st(1)
fstp dword ptr [esp + 0B0h]
fmul dword ptr [esp + 058h]
fstp dword ptr [esp + 0B4h]
fld dword ptr [esp + 0168h]
fmul dword ptr [esp + 014Ch]
fld dword ptr [esp + 050h]
fmul st(0), st(1)
fstp dword ptr [esp + 0124h]
fld dword ptr [esp + 054h]
fmul st(0), st(1)
fstp dword ptr [esp + 0128h]
fmul dword ptr [esp + 058h]
fld dword ptr [esp + 0C4h]
fadd st(0), st(1)
fstp dword ptr [esp + 0A8h]
fld dword ptr [esp + 0128h]
fadd dword ptr [esp + 0C0h]
fstp dword ptr [esp + 0A4h]
fld dword ptr [esp + 0124h]
fadd dword ptr [esp + 0BCh]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 0B4h]
fadd st(0), st(2)
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 0B0h]
fadd st(0), st(4)
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 0ACh]
fadd st(0), st(3)
fstp dword ptr [esp + 04Ch]
fadd st(0), st(1)
push edx
push esi
push 0
fadd dword ptr [esp + 084h]
push 03F800000h
push 03F800000h
push 03F800000h
push 0
push 0
sub esp, 024h
fstp dword ptr [esp + 020h]
fstp st(0)
fld dword ptr [esp + 016Ch]
fadd st(0), st(2)
fadd dword ptr [esp + 0B8h]
fstp dword ptr [esp + 01Ch]
fstp st(1)
fld dword ptr [esp + 0168h]
fadd st(0), st(1)
fadd dword ptr [esp + 0B4h]
fstp dword ptr [esp + 018h]
fstp st(0)
fld dword ptr [esp + 0ECh]
fadd dword ptr [esp + 0BCh]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 0E8h]
fadd dword ptr [esp + 0B8h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 07Ch]
fadd dword ptr [esp + 0B4h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 0A0h]
fadd dword ptr [esp + 0BCh]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 080h]
fadd dword ptr [esp + 0B8h]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 090h]
fadd dword ptr [esp + 0B4h]
fstp dword ptr [esp]
call near ptr _Z12RenderAddTrifffffffffffffffiiiiiiiiiiii
movzx eax, byte ptr [esp + 0187h]
fld dword ptr [esp + 0F8h]
movzx ecx, byte ptr [esp + 0186h]
fadd dword ptr [esp + 0108h]
movzx edx, byte ptr [esp + 0185h]
fadd dword ptr [esp + 0BCh]
movzx esi, byte ptr [esp + 0184h]
add esp, 06Ch
push eax
push ecx
push edx
push esi
push eax
push ecx
push edx
push esi
push eax
push ecx
push edx
push esi
push 03F800000h
push 0
push 0
push 0
push 03F800000h
push 03F800000h
sub esp, 024h
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 0F4h]
fadd dword ptr [esp + 0104h]
fadd dword ptr [esp + 0B8h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 0F0h]
fadd dword ptr [esp + 0100h]
fadd dword ptr [esp + 0B4h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 0A0h]
fadd dword ptr [esp + 0BCh]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 080h]
fadd dword ptr [esp + 0B8h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 090h]
fadd dword ptr [esp + 0B4h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 0ECh]
fadd dword ptr [esp + 0BCh]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 0E8h]
fadd dword ptr [esp + 0B8h]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 07Ch]
fadd dword ptr [esp + 0B4h]
fstp dword ptr [esp]
call near ptr _Z12RenderAddTrifffffffffffffffiiiiiiiiiiii
mov ebx, dword ptr [ebx + 4]
add esp, 06Ch
test ebx, ebx
jne near ptr loc_4a2da8
pop ebp
loc_4a3e87:
call near ptr _Z9RenderEndv
loc_4a3e8c:
pop edi
pop esi
pop ebx
add esp, 01E8h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
