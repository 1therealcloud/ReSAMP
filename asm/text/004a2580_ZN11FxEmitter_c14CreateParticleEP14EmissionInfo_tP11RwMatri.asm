.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwV3dNormalize:near
extern _Z21RwV3dTransformVectorsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _ZN10FxPrimBP_c11GetRWMatrixEP11RwMatrixTag:near
extern _ZN11FxManager_c11GetParticleEa:near
extern _ZN11FxManager_c14FreeUpParticleEv:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern __ftol2:near
extern _rand:near
extern fOne:byte
extern fZero:byte
extern g_fxMan:byte
extern sniperZoomValue:byte
extern sub_4a1660:near
extern sub_4a21d0:near
extern unk_858628:byte
extern unk_85862c:byte
extern unk_858fc4:byte
extern unk_859a44:byte
extern unk_85a310:byte
extern unk_85a778:byte
extern unk_85a7bc:byte
extern unk_85a7c0:byte
extern unk_85a7c8:byte
extern unk_85a7d0:byte
extern unk_bb3e00:byte
public _ZN11FxEmitter_c14CreateParticleEP14EmissionInfo_tP11RwMatrixTagP5RwV3dfP11FxPrtMult_cfh
public loc_4a25c5
public loc_4a2743
public loc_4a281f
public loc_4a283c
public loc_4a28b6
public loc_4a2931
public loc_4a2a3a
public loc_4a2a63
public loc_4a2ad2
public loc_4a2b10
.text segment byte public use32 'CODE'
_ZN11FxEmitter_c14CreateParticleEP14EmissionInfo_tP11RwMatrixTagP5RwV3dfP11FxPrtMult_cfh:
sub esp, 034h
push ebp
push esi
mov ebp, ecx
push 0
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c11GetParticleEa
mov esi, eax
test esi, esi
jne short loc_4a25c5
mov eax, dword ptr [ebp + 8]
test byte ptr [eax + 062h], 020h
je near ptr loc_4a2b10
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14FreeUpParticleEv
push esi
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c11GetParticleEa
mov esi, eax
test esi, esi
je near ptr loc_4a2b10
loc_4a25c5:
push ebx
push edi
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov edi, dword ptr [esp + 048h]
mov ebx, dword ptr [esp + 058h]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_85a7d0]
fsub dword ptr ds:[fOne]
fmul dword ptr [edi + 040h]
fadd dword ptr [edi + 03Ch]
fmul dword ptr [ebx + 018h]
mov dword ptr [esi + 0Ch], 0
fstp dword ptr [esi + 8]
mov edx, dword ptr [ebp + 8]
mov dword ptr [esi + 028h], edx
fld dword ptr [ebx]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov byte ptr [esi + 02Ch], al
fld dword ptr [ebx + 4]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov byte ptr [esi + 02Dh], al
fld dword ptr [ebx + 8]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov byte ptr [esi + 02Eh], al
fld dword ptr [ebx + 0Ch]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov byte ptr [esi + 02Fh], al
fld dword ptr [ebx + 010h]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov byte ptr [esi + 030h], al
fld dword ptr [ebx + 014h]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov byte ptr [esi + 031h], al
mov al, byte ptr [esp + 060h]
mov byte ptr [esi + 037h], al
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 060h], edx
fild dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov byte ptr [esi + 032h], al
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 060h], edx
fild dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov byte ptr [esi + 033h], al
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 060h], edx
fild dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov byte ptr [esi + 034h], al
fld dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov byte ptr [esi + 035h], al
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov al, byte ptr [esi + 037h]
test al, al
mov ebx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 060h], edx
fild dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858fc4]
fld dword ptr [edi + 054h]
fsub dword ptr [edi + 050h]
fmulp st(1), st(0)
fadd dword ptr [edi + 050h]
mov byte ptr [esi + 036h], 0FFh
fstp dword ptr [esi + 038h]
je short loc_4a2743
mov ecx, dword ptr [ebp + 4]
push ebx
call near ptr _ZN10FxPrimBP_c11GetRWMatrixEP11RwMatrixTag
loc_4a2743:
fld dword ptr [edi + 4]
fabs
fcomp qword ptr ds:[unk_85a7c8]
fnstsw ax
test ah, 1
jne near ptr loc_4a283c
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 060h], edx
fild dword ptr [esp + 060h]
fmul dword ptr ds:[unk_85a7d0]
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 060h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 048h], edx
fild dword ptr [esp + 048h]
fmul dword ptr ds:[unk_85a7d0]
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 048h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 058h], edx
fild dword ptr [esp + 058h]
fmul dword ptr ds:[unk_85a7d0]
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 058h]
fld dword ptr [edi + 4]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 058h]
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 048h]
fnstsw ax
faddp st(1), st(0)
test ah, 5
fld dword ptr [esp + 060h]
fmul dword ptr [esp + 060h]
faddp st(1), st(0)
fsqrt
fdivr qword ptr ds:[unk_85a310]
jnp short loc_4a281f
fstp dword ptr [esp + 04Ch]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 05Ch], edx
fild dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr [esp + 04Ch]
loc_4a281f:
fmul dword ptr [edi + 4]
fld dword ptr [esp + 060h]
fmul st(0), st(1)
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 048h]
fmul st(0), st(1)
fstp dword ptr [esp + 048h]
fmul dword ptr [esp + 058h]
jmp short loc_4a28b6
loc_4a283c:
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 060h], edx
fild dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858fc4]
fld dword ptr [edi + 014h]
fsub dword ptr [edi + 8]
fmulp st(1), st(0)
fadd dword ptr [edi + 8]
fstp dword ptr [esp + 060h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 048h], edx
fild dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858fc4]
fld dword ptr [edi + 018h]
fsub dword ptr [edi + 0Ch]
fmulp st(1), st(0)
fadd dword ptr [edi + 0Ch]
fstp dword ptr [esp + 048h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 058h], edx
fild dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858fc4]
fld dword ptr [edi + 01Ch]
fsub dword ptr [edi + 010h]
fmulp st(1), st(0)
fadd dword ptr [edi + 010h]
loc_4a28b6:
fld dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 050h]
test ecx, ecx
fadd dword ptr [edi + 044h]
fld dword ptr [esp + 048h]
fadd dword ptr [edi + 048h]
fxch st(2)
fadd dword ptr [edi + 04Ch]
fld st(0)
fmul dword ptr [ebx + 020h]
fld st(3)
fmul dword ptr [ebx + 010h]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [ebx]
faddp st(1), st(0)
fadd dword ptr [ebx + 030h]
fstp dword ptr [esi + 010h]
fld st(0)
fmul dword ptr [ebx + 024h]
fld st(3)
fmul dword ptr [ebx + 014h]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fadd dword ptr [ebx + 034h]
fstp dword ptr [esi + 014h]
fmul dword ptr [ebx + 028h]
fxch st(2)
fmul dword ptr [ebx + 018h]
faddp st(2), st(0)
fmul dword ptr [ebx + 8]
faddp st(1), st(0)
fadd dword ptr [ebx + 038h]
fstp dword ptr [esi + 018h]
je short loc_4a2931
mov edi, dword ptr [ecx]
lea eax, [esi + 01Ch]
mov edx, eax
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
jmp near ptr loc_4a2ad2
loc_4a2931:
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 060h], edx
fild dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[unk_85a7c0]
fstp dword ptr [esp + 058h]
fld dword ptr [edi + 034h]
fmul dword ptr ds:[unk_85a7bc]
fstp dword ptr [esp + 060h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 048h], edx
fild dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858fc4]
fld dword ptr [edi + 038h]
fmul dword ptr ds:[unk_85a7bc]
fsub dword ptr [esp + 060h]
fmulp st(1), st(0)
fadd dword ptr [esp + 060h]
fmul dword ptr ds:[unk_85a778]
fld st(0)
call near ptr __ftol2
and eax, 0FFh
fld dword ptr [eax*4 + unk_bb3e00]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 058h]
fmul dword ptr ds:[unk_85a778]
fst dword ptr [esp + 060h]
fadd dword ptr ds:[unk_859a44]
call near ptr __ftol2
and eax, 0FFh
fld dword ptr [eax*4 + unk_bb3e00]
fmul dword ptr [esp + 048h]
fstp dword ptr [esp + 020h]
fadd dword ptr ds:[unk_859a44]
call near ptr __ftol2
and eax, 0FFh
fld dword ptr [eax*4 + unk_bb3e00]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 060h]
call near ptr __ftol2
and eax, 0FFh
fld dword ptr [eax*4 + unk_bb3e00]
fmul dword ptr [esp + 048h]
fstp dword ptr [esp + 028h]
fld dword ptr [edi + 028h]
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 041h
jne short loc_4a2a3a
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 018h]
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], ecx
jmp short loc_4a2a63
loc_4a2a3a:
mov edx, dword ptr [edi + 028h]
mov eax, dword ptr [edi + 02Ch]
mov ecx, dword ptr [edi + 030h]
mov dword ptr [esp + 014h], edx
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
lea eax, [esp + 018h]
push eax
mov dword ptr [esp + 024h], ecx
call near ptr _RwV3dNormalize
fstp st(0)
add esp, 8
loc_4a2a63:
push ebx
push 1
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 044h]
push edx
call near ptr _Z21RwV3dTransformVectorsP5RwV3dPKS_iPK11RwMatrixTag
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 044h]
push edx
call near ptr sub_4a1660
add esp, 01Ch
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
lea eax, [esi + 01Ch]
mov dword ptr [esp + 060h], edx
fild dword ptr [esp + 060h]
fmul dword ptr ds:[unk_85a7d0]
fsub dword ptr ds:[fOne]
fmul dword ptr [edi + 024h]
fadd dword ptr [edi + 020h]
fld dword ptr [esp + 02Ch]
fmul st(0), st(1)
fstp dword ptr [eax]
fld dword ptr [esp + 030h]
fmul st(0), st(1)
fstp dword ptr [esi + 020h]
fld dword ptr [esp + 034h]
fmul st(0), st(1)
fstp dword ptr [esi + 024h]
fstp st(0)
loc_4a2ad2:
mov edx, dword ptr [ebp + 8]
fld dword ptr [edx + 068h]
mov edx, dword ptr [esp + 054h]
fadd dword ptr [eax]
push esi
push edx
fstp dword ptr [eax]
mov eax, dword ptr [ebp + 8]
fld dword ptr [eax + 06Ch]
fadd dword ptr [esi + 020h]
fstp dword ptr [esi + 020h]
mov ecx, dword ptr [ebp + 8]
fld dword ptr [ecx + 070h]
fadd dword ptr [esi + 024h]
fstp dword ptr [esi + 024h]
mov ecx, dword ptr [ebp + 4]
call near ptr sub_4a21d0
mov ecx, dword ptr [ebp + 4]
push esi
add ecx, 020h
call near ptr _ZN6List_c7AddItemEP10ListItem_c
pop edi
pop ebx
loc_4a2b10:
mov eax, esi
pop esi
pop ebp
add esp, 034h
ret 01Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
