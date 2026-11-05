.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwV3dNormalize:near
extern _Z11RenderBeginP8RwRasterP11RwMatrixTagj:near
extern _Z12RenderAddTrifffffffffffffffiiiiiiiiiiii:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z9RenderEndv:near
extern _ZN10FxSystem_c18GetCompositeMatrixEP11RwMatrixTag:near
extern _ZN11FxManager_c16FxRwMatrixCreateEv:near
extern _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag:near
extern _ZN6List_c11GetNumItemsEv:near
extern fZero:byte
extern g_fxMan:byte
extern sub_4a1780:near
extern sub_4a4a80:near
extern unk_858b8c:byte
extern unk_859a3c:byte
extern unk_859e2c:byte
extern unk_85a7bc:byte
public _ZN13FxEmitterBP_c14RenderHeatHazeEP8RwCamerajf
public loc_4a19cb
public loc_4a19d0
public loc_4a1a0d
public loc_4a1a24
public loc_4a1abe
public loc_4a1adb
public loc_4a1bed
public loc_4a1c2b
public loc_4a1c4c
public loc_4a1c4e
public loc_4a1c65
public loc_4a1c80
public loc_4a1c96
public loc_4a1cb0
public loc_4a1cc6
public loc_4a1d3a
public loc_4a1d65
public loc_4a1e10
public loc_4a1e55
public loc_4a1e6c
public loc_4a1e83
public loc_4a1e88
public loc_4a1e8f
public loc_4a1e95
public loc_4a1eb4
public loc_4a21bd
public loc_4a21c3
public loc_4a21c4
.text segment byte public use32 'CODE'
_ZN13FxEmitterBP_c14RenderHeatHazeEP8RwCamerajf:
sub esp, 012Ch
push ebp
mov ebp, ecx
push edi
lea edi, [ebp + 020h]
mov ecx, edi
mov dword ptr [esp + 034h], ebp
call near ptr _ZN6List_c11GetNumItemsEv
test eax, eax
je near ptr loc_4a21c4
mov eax, dword ptr [ebp + 0Ch]
push ebx
mov ebx, dword ptr [eax]
mov ecx, edi
mov dword ptr [esp + 058h], ebx
call near ptr _ZN6List_c11GetNumItemsEv
test eax, eax
je near ptr loc_4a21c3
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push 1
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [eax + 020h]
push 1
xor esi, esi
push esi
push ebx
call near ptr _Z11RenderBeginP8RwRasterP11RwMatrixTagj
mov ecx, dword ptr [esp + 0164h]
mov eax, dword ptr [ecx + 4]
mov ebx, dword ptr [edi]
add eax, 010h
add esp, 024h
cmp ebx, esi
mov dword ptr [esp + 04Ch], eax
je near ptr loc_4a21bd
jmp short loc_4a19d0
loc_4a19cb:
mov ebp, dword ptr [esp + 03Ch]
nop
loc_4a19d0:
mov al, byte ptr [ebx + 037h]
test al, al
je short loc_4a1a0d
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov ecx, dword ptr [ebx + 028h]
mov edi, eax
push edi
call near ptr _ZN10FxSystem_c18GetCompositeMatrixEP11RwMatrixTag
push edi
push 1
lea edx, [ebx + 010h]
push edx
lea eax, [esp + 03Ch]
push eax
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 010h
push edi
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
jmp short loc_4a1a24
loc_4a1a0d:
lea ecx, [ebx + 010h]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 030h], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 034h], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 038h], ecx
loc_4a1a24:
fld dword ptr [ebx + 0Ch]
mov eax, dword ptr [ebx + 028h]
fdiv dword ptr [ebx + 8]
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 054h]
lea edx, [esp + 098h]
push edx
mov edx, dword ptr [ecx + 0Ch]
push esi
push edx
push esi
push ecx
lea ecx, [ebp + 02Ch]
fstp dword ptr [esp]
push eax
call near ptr sub_4a4a80
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov ebp, eax
mov ecx, dword ptr [ebp + 0Ch]
mov eax, 03F800000h
or ecx, 020003h
mov dword ptr [ebp + 028h], eax
mov dword ptr [ebp + 014h], eax
mov dword ptr [ebp], eax
mov dword ptr [ebp + 010h], esi
mov dword ptr [ebp + 8], esi
mov dword ptr [ebp + 4], esi
mov dword ptr [ebp + 024h], esi
mov dword ptr [ebp + 020h], esi
mov dword ptr [ebp + 018h], esi
mov dword ptr [ebp + 038h], esi
mov dword ptr [ebp + 034h], esi
mov dword ptr [ebp + 030h], esi
mov dword ptr [ebp + 0Ch], ecx
mov al, byte ptr [esp + 0111h]
test al, al
je near ptr loc_4a1bed
mov al, byte ptr [esp + 0112h]
test al, al
je short loc_4a1abe
lea ecx, [ebx + 01Ch]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 018h], eax
mov ecx, dword ptr [ecx + 8]
jmp short loc_4a1adb
loc_4a1abe:
mov edx, dword ptr [esp + 0114h]
mov eax, dword ptr [esp + 0118h]
mov ecx, dword ptr [esp + 011Ch]
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
loc_4a1adb:
lea edx, [esp + 014h]
push edx
lea eax, [esp + 018h]
push eax
mov dword ptr [esp + 024h], ecx
call near ptr _RwV3dNormalize
fstp st(0)
mov eax, dword ptr [esp + 054h]
fld dword ptr [eax + 030h]
lea ecx, [esp + 058h]
fsubr dword ptr [esp + 038h]
push ecx
lea edx, [esp + 05Ch]
fstp dword ptr [esp + 05Ch]
fld dword ptr [eax + 034h]
push edx
fsubr dword ptr [esp + 044h]
fstp dword ptr [esp + 064h]
fld dword ptr [eax + 038h]
fsubr dword ptr [esp + 048h]
fstp dword ptr [esp + 068h]
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [esp + 068h]
add esp, 010h
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 054h]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 014h]
fsubp st(1), st(0)
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 054h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 018h]
fsubp st(1), st(0)
fst dword ptr [esp + 028h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 020h]
fsubp st(1), st(0)
mov edx, dword ptr [esp + 024h]
mov eax, ebp
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 018h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [esp + 014h]
lea eax, [ebp + 010h]
mov dword ptr [eax], edx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 044h]
fsubp st(1), st(0)
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 040h]
fstp dword ptr [esp + 048h]
mov edx, dword ptr [esp + 048h]
mov dword ptr [ebp + 020h], eax
mov dword ptr [ebp + 024h], ecx
mov dword ptr [ebp + 028h], edx
jmp short loc_4a1c4e
loc_4a1bed:
mov al, byte ptr [esp + 0110h]
test al, al
mov edi, ebp
mov ecx, 010h
je short loc_4a1c2b
lea esi, [esp + 0D0h]
rep movsd
mov eax, dword ptr [esp + 0F0h]
mov ecx, dword ptr [esp + 0F4h]
mov edx, dword ptr [esp + 0F8h]
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 044h], ecx
mov dword ptr [esp + 048h], edx
jmp short loc_4a1c4c
loc_4a1c2b:
mov eax, dword ptr [esp + 04Ch]
mov esi, dword ptr [esp + 04Ch]
add eax, 020h
rep movsd
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 040h], ecx
mov dword ptr [esp + 044h], edx
mov dword ptr [esp + 048h], eax
loc_4a1c4c:
xor esi, esi
loc_4a1c4e:
mov al, byte ptr [ebx + 036h]
cmp al, 0FFh
je short loc_4a1c65
movzx ecx, al
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [ebx + 038h]
loc_4a1c65:
fld dword ptr [ebx + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4a1c96
fld dword ptr [ebx + 038h]
jmp short loc_4a1c80
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4a1c80:
fadd dword ptr ds:[unk_859e2c]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_4a1c80
fstp dword ptr [ebx + 038h]
loc_4a1c96:
fld dword ptr [ebx + 038h]
fcomp dword ptr ds:[unk_859e2c]
fnstsw ax
test ah, 1
jne short loc_4a1cc6
fld dword ptr [ebx + 038h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4a1cb0:
fsub dword ptr ds:[unk_859e2c]
fcom dword ptr ds:[unk_859e2c]
fnstsw ax
test ah, 1
je short loc_4a1cb0
fstp dword ptr [ebx + 038h]
loc_4a1cc6:
fld dword ptr [ebx + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4a1d3a
fld dword ptr [ebx + 038h]
push ecx
fmul dword ptr ds:[unk_85a7bc]
lea edx, [esp + 044h]
lea eax, [esp + 024h]
fstp dword ptr [esp]
push edx
push ebp
push eax
call near ptr sub_4a1780
fld dword ptr [esp + 054h]
fmul dword ptr [esp + 038h]
add esp, 010h
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 024h]
fsubp st(1), st(0)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 028h]
fsubp st(1), st(0)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 020h]
fsubp st(1), st(0)
fstp dword ptr [esp + 01Ch]
jmp short loc_4a1d65
loc_4a1d3a:
mov ecx, ebp
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [ebp + 010h]
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [ebp + 014h]
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 018h], eax
mov ecx, dword ptr [ebp + 018h]
mov dword ptr [esp + 01Ch], ecx
loc_4a1d65:
push ebp
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
movzx edx, byte ptr [ebx + 032h]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fsub dword ptr ds:[unk_858b8c]
fmul dword ptr [esp + 0ACh]
fadd dword ptr [esp + 0A4h]
fstp dword ptr [esp + 0A4h]
movzx eax, byte ptr [ebx + 033h]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fsub dword ptr ds:[unk_858b8c]
fmul dword ptr [esp + 0B0h]
fadd dword ptr [esp + 0A8h]
fstp dword ptr [esp + 0A8h]
mov al, byte ptr [ebx + 030h]
cmp al, 0FFh
jae short loc_4a1e10
movzx ecx, al
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fmul dword ptr [esp + 0A4h]
fstp dword ptr [esp + 0A4h]
movzx edx, byte ptr [ebx + 030h]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fmul dword ptr [esp + 0A8h]
fstp dword ptr [esp + 0A8h]
loc_4a1e10:
mov al, byte ptr [esp + 0CCh]
test al, al
mov byte ptr [esp + 098h], 0
mov byte ptr [esp + 099h], 0
mov byte ptr [esp + 09Ah], 0
je short loc_4a1e88
mov al, byte ptr [esp + 0CDh]
cmp al, 1
je short loc_4a1e88
cmp al, 2
jne short loc_4a1e55
mov ecx, dword ptr [esp + 03Ch]
mov eax, dword ptr [ecx + 010h]
cmp eax, esi
je short loc_4a1e83
mov eax, dword ptr [eax]
mov dword ptr [esp + 02Ch], eax
jmp short loc_4a1e95
loc_4a1e55:
cmp al, 3
jne short loc_4a1e6c
mov ecx, dword ptr [esp + 03Ch]
mov eax, dword ptr [ecx + 014h]
cmp eax, esi
je short loc_4a1e83
mov eax, dword ptr [eax]
mov dword ptr [esp + 02Ch], eax
jmp short loc_4a1e95
loc_4a1e6c:
cmp al, 4
jne short loc_4a1e95
mov ecx, dword ptr [esp + 03Ch]
mov eax, dword ptr [ecx + 018h]
cmp eax, esi
je short loc_4a1e83
mov eax, dword ptr [eax]
mov dword ptr [esp + 02Ch], eax
jmp short loc_4a1e95
loc_4a1e83:
mov ecx, dword ptr [ecx + 0Ch]
jmp short loc_4a1e8f
loc_4a1e88:
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [eax + 0Ch]
loc_4a1e8f:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 02Ch], edx
loc_4a1e95:
mov edi, dword ptr [esp + 02Ch]
cmp dword ptr [esp + 05Ch], edi
je short loc_4a1eb4
call near ptr _Z9RenderEndv
push 1
push esi
push edi
mov dword ptr [esp + 068h], edi
call near ptr _Z11RenderBeginP8RwRasterP11RwMatrixTagj
add esp, 0Ch
loc_4a1eb4:
fld dword ptr [esp + 0B4h]
movzx eax, byte ptr [esp + 09Bh]
fmul dword ptr [esp + 0A8h]
movzx edi, byte ptr [esp + 09Ah]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
movzx ebp, byte ptr [esp + 099h]
fld st(1)
fmul dword ptr [esp + 018h]
fxch st(2)
movzx ecx, byte ptr [esp + 098h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 0B8h]
fmul dword ptr [esp + 0A8h]
push eax
fld dword ptr [esp + 018h]
push edi
push ebp
fmul st(0), st(1)
push ecx
push eax
fstp dword ptr [esp + 08Ch]
push edi
fld dword ptr [esp + 030h]
push ebp
fmul st(0), st(1)
push ecx
push eax
fstp dword ptr [esp + 0A0h]
fmul dword ptr [esp + 040h]
push edi
fstp dword ptr [esp + 0A8h]
fld dword ptr [esp + 0E4h]
fmul dword ptr [esp + 0CCh]
fld dword ptr [esp + 048h]
fmul st(0), st(1)
fstp dword ptr [esp + 090h]
fld dword ptr [esp + 04Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 094h]
fmul dword ptr [esp + 050h]
fstp dword ptr [esp + 098h]
fld dword ptr [esp + 0E8h]
fmul dword ptr [esp + 0CCh]
fld dword ptr [esp + 048h]
fmul st(0), st(1)
fstp dword ptr [esp + 0B4h]
fld dword ptr [esp + 04Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 0B8h]
fmul dword ptr [esp + 050h]
fld dword ptr [esp + 0A8h]
fadd st(0), st(1)
fstp dword ptr [esp + 09Ch]
fld dword ptr [esp + 0B8h]
fadd dword ptr [esp + 0A4h]
fstp dword ptr [esp + 0B0h]
fld dword ptr [esp + 0B4h]
fadd dword ptr [esp + 0A0h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 098h]
fadd st(0), st(2)
fstp dword ptr [esp + 0ACh]
fld dword ptr [esp + 094h]
fadd st(0), st(4)
fstp dword ptr [esp + 088h]
fld dword ptr [esp + 090h]
fadd st(0), st(3)
fstp dword ptr [esp + 08Ch]
fadd st(0), st(1)
push ebp
push ecx
push esi
fadd dword ptr [esp + 06Ch]
push 03F800000h
push 03F800000h
push 03F800000h
push esi
push esi
sub esp, 024h
fstp dword ptr [esp + 020h]
fstp st(0)
fld dword ptr [esp + 0FCh]
fadd st(0), st(2)
fadd dword ptr [esp + 0A0h]
fstp dword ptr [esp + 01Ch]
fstp st(1)
fld dword ptr [esp + 0F8h]
fadd st(0), st(1)
fadd dword ptr [esp + 09Ch]
fstp dword ptr [esp + 018h]
fstp st(0)
fld dword ptr [esp + 0A4h]
fadd dword ptr [esp + 0E0h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 0A0h]
fadd dword ptr [esp + 0F4h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 07Ch]
fadd dword ptr [esp + 09Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 0A4h]
fadd dword ptr [esp + 0F0h]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 0A0h]
fadd dword ptr [esp + 0CCh]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 0D0h]
fadd dword ptr [esp + 09Ch]
fstp dword ptr [esp]
call near ptr _Z12RenderAddTrifffffffffffffffiiiiiiiiiiii
movzx eax, byte ptr [esp + 0107h]
fld dword ptr [esp + 0DCh]
movzx ecx, byte ptr [esp + 0106h]
fadd dword ptr [esp + 0ECh]
movzx edx, byte ptr [esp + 0105h]
fadd dword ptr [esp + 0A4h]
movzx edi, byte ptr [esp + 0104h]
add esp, 06Ch
push eax
push ecx
push edx
push edi
push eax
push ecx
push edx
push edi
push eax
push ecx
push edx
push edi
push 03F800000h
push esi
push esi
push esi
push 03F800000h
push 03F800000h
sub esp, 024h
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 0D8h]
fadd dword ptr [esp + 0E8h]
fadd dword ptr [esp + 0A0h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 0D4h]
fadd dword ptr [esp + 0E4h]
fadd dword ptr [esp + 09Ch]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 0A4h]
fadd dword ptr [esp + 0F0h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 0A0h]
fadd dword ptr [esp + 0CCh]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 0D0h]
fadd dword ptr [esp + 09Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 0A4h]
fadd dword ptr [esp + 0E0h]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 0A0h]
fadd dword ptr [esp + 0F4h]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 07Ch]
fadd dword ptr [esp + 09Ch]
fstp dword ptr [esp]
call near ptr _Z12RenderAddTrifffffffffffffffiiiiiiiiiiii
mov ebx, dword ptr [ebx + 4]
add esp, 06Ch
cmp ebx, esi
jne near ptr loc_4a19cb
loc_4a21bd:
call near ptr _Z9RenderEndv
pop esi
loc_4a21c3:
pop ebx
loc_4a21c4:
pop edi
pop ebp
add esp, 012Ch
ret 0Ch
db 090h
.text ends
end
