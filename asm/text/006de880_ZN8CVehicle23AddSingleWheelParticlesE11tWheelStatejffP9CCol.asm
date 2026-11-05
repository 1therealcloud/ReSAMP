.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CVector__Magnitude:near
extern CVector__Scale_0:near
extern CVector__Sub:near
extern _CSurfaceData__getFrictionEffect:near
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CSkidmarks11RegisterOneEjRK7CVectorff13eSkidmarkTypePbf:near
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN14SurfaceInfos_c7IsWaterEj:near
extern _ZN4Fx_c9AddSparksER7CVectorS1_fiS0_hff:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN7CVector15NormaliseAndMagEv:near
extern _ZN8CVehicle20AddWheelDirtAndWaterER9CColPointjhh:near
extern _ZN8CVehicle9MakeDirtyER9CColPoint:near
extern __ftol2:near
extern _rand:near
extern _vectorOpPlus:near
extern dummy_406D70:near
extern fOne:byte
extern g_fx:byte
extern g_surfaceInfos:byte
extern pSmokeII_3_expandFx:byte
extern randomf:near
extern sub_506eb0:near
extern unk_858b10:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c20:byte
extern unk_858c24:byte
extern unk_858c98:byte
extern unk_858cc4:byte
extern unk_858cec:byte
extern unk_858fa0:byte
extern unk_858fc4:byte
extern unk_858fcc:byte
extern unk_85950c:byte
extern unk_859a44:byte
extern unk_859b60:byte
extern unk_859ce4:byte
extern unk_85a6e8:byte
extern unk_85a700:byte
extern unk_871d94:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN8CVehicle23AddSingleWheelParticlesE11tWheelStatejffP9CColPointP7CVectorfijPbj
public loc_6de8b5
public loc_6de8c3
public loc_6de8c8
public loc_6de915
public loc_6de93a
public loc_6de94b
public loc_6de95b
public loc_6de962
public loc_6de9d7
public loc_6de9dc
public loc_6de9f4
public loc_6de9f6
public loc_6dea2b
public loc_6deaf9
public loc_6deb01
public loc_6deb9e
public loc_6debe9
public loc_6dec28
public loc_6dec3c
public loc_6dec8d
public loc_6deca8
public loc_6decea
public loc_6ded99
public loc_6deda7
public loc_6dedaf
public loc_6dede5
public loc_6dee00
public loc_6dee95
public loc_6deedb
public loc_6deef7
public loc_6def03
public loc_6defcf
public loc_6defdd
public loc_6defe5
public loc_6df01a
public loc_6df040
public loc_6df0d5
public loc_6df130
public loc_6df14e
public loc_6df197
public loc_6df211
public loc_6df244
public loc_6df252
public loc_6df308
public loc_6df34f
public loc_6df356
public loc_6df36d
public loc_6df3ae
public loc_6df3b9
.text segment byte public use32 'CODE'
_ZN8CVehicle23AddSingleWheelParticlesE11tWheelStatejffP9CColPointP7CVectorfijPbj:
sub esp, 0C8h
push ebx
push ebp
push esi
push edi
push 0
push -1
mov esi, ecx
call near ptr _Z17FindPlayerVehicleib
mov edx, eax
mov eax, dword ptr [esi + 01Ch]
add esp, 8
test eax, 020000h
jne near ptr loc_6df3b9
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6de8b5
lea ecx, [esi + 4]
loc_6de8b5:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6de8c3
add eax, 030h
jmp short loc_6de8c8
loc_6de8c3:
mov eax, offset unk_b6f02c
loc_6de8c8:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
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
fcom dword ptr ds:[unk_85a6e8]
fnstsw ax
test ah, 041h
jne short loc_6de915
test byte ptr [esi + 042Dh], 1
jne short loc_6de915
fstp st(0)
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0C8h
ret 02Ch
loc_6de915:
fcom dword ptr ds:[unk_85a700]
mov byte ptr [esp + 013h], 1
fnstsw ax
test ah, 041h
jne short loc_6de93a
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
fstp st(0)
xor eax, eax
mov al, byte ptr [esi + 022h]
add eax, edx
test al, 3
jmp short loc_6de95b
loc_6de93a:
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 041h
je short loc_6de94b
test edx, edx
jne short loc_6de962
loc_6de94b:
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
xor ecx, ecx
mov cl, byte ptr [esi + 022h]
add ecx, edx
test cl, 1
loc_6de95b:
je short loc_6de962
mov byte ptr [esp + 013h], 0
loc_6de962:
fld dword ptr [esp + 0E4h]
fcomp dword ptr ds:[unk_871d94]
fnstsw ax
test ah, 1
je near ptr loc_6df3b9
mov ebp, dword ptr [esp + 0ECh]
movzx edx, byte ptr [ebp + 023h]
push edx
mov ecx, offset g_surfaceInfos
mov byte ptr [esp + 02Ch], 0
call near ptr _ZN14SurfaceInfos_c7IsWaterEj
test al, al
mov edi, dword ptr [esp + 0F0h]
jne short loc_6de9d7
test dword ptr [esi + 040h], 08000000h
je short loc_6de9dc
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [edi + 4]
push 0
push 1
lea eax, [esp + 020h]
push eax
mov eax, dword ptr [edi]
push ecx
push edx
push eax
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
je short loc_6de9dc
fld dword ptr [esp + 018h]
fcomp dword ptr [edi + 8]
fnstsw ax
test ah, 1
jne short loc_6de9dc
loc_6de9d7:
mov byte ptr [esp + 028h], 1
loc_6de9dc:
fld dword ptr [esp + 0E8h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6de9f4
mov bl, 1
jmp short loc_6de9f6
loc_6de9f4:
xor bl, bl
loc_6de9f6:
mov eax, dword ptr [esp + 0E0h]
mov ecx, 1
cmp eax, ecx
jne near ptr loc_6deb9e
fld dword ptr [esp + 0E8h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
je short loc_6dea2b
cmp dword ptr [esp + 0DCh], ecx
jne near ptr loc_6deb9e
loc_6dea2b:
movzx ecx, byte ptr [ebp + 023h]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__getFrictionEffect
cmp eax, 1
jne near ptr loc_6deb9e
fld dword ptr [esi + 044h]
mov eax, dword ptr [esp + 0DCh]
cmp eax, 1
fmul dword ptr ds:[unk_859b60]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 048h]
fmul dword ptr ds:[unk_859b60]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 04Ch]
fmul dword ptr ds:[unk_859b60]
fadd dword ptr ds:[unk_858fa0]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 0E8h]
fmul dword ptr ds:[unk_85950c]
fstp dword ptr [esp + 014h]
jne short loc_6deaf9
fld dword ptr [esp + 0E8h]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_6deaf9
mov edx, dword ptr [esi + 049Ch]
mov eax, dword ptr [esi + 014h]
push 0C1400000h
mov ecx, edx
push ecx
add eax, 010h
mov dword ptr [esp + 020h], edx
push eax
lea edx, [esp + 060h]
push edx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea eax, [esp + 068h]
push eax
call near ptr CVector__Scale_0
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], eax
fld dword ptr [esp + 030h]
fadd dword ptr ds:[unk_858fa0]
add esp, 0Ch
mov dword ptr [esp + 014h], 041200000h
fstp dword ptr [esp + 024h]
jmp short loc_6deb01
loc_6deaf9:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
loc_6deb01:
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 034h], ecx
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 02Ch], edx
call near ptr _ZN7CVector15NormaliseAndMagEv
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esi + 044h]
fld dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 048h]
push 03E99999Ah
push 03DCCCCCDh
push 1
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esi + 04Ch]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr __ftol2
mov ecx, dword ptr [esp + 030h]
push eax
push ecx
lea edx, [esp + 04Ch]
push edx
push edi
mov ecx, offset g_fx
call near ptr _ZN4Fx_c9AddSparksER7CVectorS1_fiS0_hff
mov al, byte ptr [ebp + 023h]
mov cl, byte ptr [ebp + 020h]
push 1
push 0
push 03F800000h
push 03F800000h
push 0
mov byte ptr [esp + 02Ch], al
mov edx, dword ptr [esp + 02Ch]
push edi
mov byte ptr [esp + 02Ch], cl
mov eax, dword ptr [esp + 02Ch]
push edx
push eax
push 0
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
push esi
mov ecx, offset AudioEngine
call near ptr sub_506eb0
loc_6deb9e:
push ebp
mov ecx, esi
call near ptr _ZN8CVehicle9MakeDirtyER9CColPoint
mov eax, dword ptr [esp + 0DCh]
dec eax
je near ptr loc_6df197
dec eax
je near ptr loc_6def03
fld dword ptr [esp + 0E8h]
dec eax
fcomp dword ptr ds:[unk_858b10]
fnstsw ax
je near ptr loc_6decea
test ah, 041h
jne short loc_6debe9
mov ecx, dword ptr [esp + 028h]
push ecx
movzx edx, bl
push 0
push edx
push ebp
mov ecx, esi
call near ptr _ZN8CVehicle20AddWheelDirtAndWaterER9CColPointjhh
loc_6debe9:
test byte ptr [esi + 042Dh], 1
mov ebp, dword ptr [esp + 0100h]
mov ebx, dword ptr [esp + 0F8h]
je short loc_6dec28
test bl, 1
je short loc_6dec28
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858cec]
fnstsw ax
test ah, 041h
je short loc_6dec3c
loc_6dec28:
cmp byte ptr [ebp], 0
jne short loc_6dec3c
test byte ptr [esp + 0104h], 2
je near ptr loc_6df3b9
loc_6dec3c:
cmp dword ptr [esp + 0E0h], 1
je near ptr loc_6df3b9
cmp word ptr [esi + 022h], 01D7h
mov eax, dword ptr [edi]
mov ecx, dword ptr [edi + 4]
mov edx, dword ptr [edi + 8]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], edx
jne short loc_6deca8
cmp ebx, 2
push 03E19999Ah
jge short loc_6dec8d
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esp + 068h]
push ecx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 020h]
call near ptr _vectorOpPlus
jmp short loc_6deca8
loc_6dec8d:
mov edx, dword ptr [esi + 014h]
push edx
lea eax, [esp + 074h]
push eax
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 020h]
call near ptr dummy_406D70
loc_6deca8:
mov al, byte ptr [esp + 028h]
test al, al
jne near ptr loc_6df3b9
mov edx, dword ptr [esi]
mov edi, dword ptr [esi + 014h]
xor eax, eax
mov al, bl
mov ecx, esi
and eax, 0FFFFFF01h
push eax
call dword ptr [edx + 0FCh]
mov edx, dword ptr [edi + 014h]
mov eax, dword ptr [edi + 010h]
push ecx
mov ecx, dword ptr [esp + 0100h]
fstp dword ptr [esp]
push ebp
push ecx
push edx
push eax
lea ecx, [esp + 030h]
push ecx
jmp near ptr loc_6df3ae
loc_6decea:
test ah, 041h
jne near ptr loc_6dee95
mov edx, dword ptr [esp + 028h]
push edx
movzx eax, bl
push 0
push eax
push ebp
mov ecx, esi
call near ptr _ZN8CVehicle20AddWheelDirtAndWaterER9CColPointjhh
test eax, eax
je near ptr loc_6dee95
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_6dee95
push 03E99999Ah
push 03F800000h
push 03F333333h
push 03F000000h
push 03F800000h
push 03F666666h
push 03F666666h
lea ecx, [esp + 054h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
mov eax, dword ptr [esi + 0594h]
cmp eax, 9
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 03F000000h
mov dword ptr [esp + 014h], 040000000h
je short loc_6ded99
cmp eax, 2
je short loc_6ded99
cmp eax, 0Ah
jne short loc_6dedaf
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 050h]
jmp short loc_6deda7
loc_6ded99:
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 048h]
loc_6deda7:
mov dword ptr [esp + 014h], 040400000h
loc_6dedaf:
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
lea edx, [esi + 044h]
push edx
lea eax, [esp + 024h]
push eax
call near ptr CVector__Scale_0
add esp, 0Ch
lea ecx, [esp + 01Ch]
call near ptr CVector__Magnitude
fmul dword ptr [esp + 014h]
call near ptr __ftol2
cmp eax, 1
mov ebx, 1
jl short loc_6dede5
mov ebx, eax
loc_6dede5:
xor ebp, ebp
test ebx, ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 018h], ebp
jle near ptr loc_6dee95
fild dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
nop
loc_6dee00:
push 03F800000h
push 03F000000h
call near ptr randomf
fst dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858c20]
add esp, 4
lea ecx, [esp + 020h]
lea edx, [esp + 0D0h]
fst dword ptr [esp + 040h]
fstp dword ptr [esp + 03Ch]
fild dword ptr [esp + 01Ch]
fdiv dword ptr [esp + 018h]
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp]
push ecx
push edx
call near ptr CVector__Scale_0
push eax
lea eax, [esp + 064h]
push edi
push eax
call near ptr CVector__Sub
mov ecx, dword ptr [esi + 012Ch]
add esp, 018h
push 0
push 03F19999Ah
push ecx
push 0BF800000h
lea edx, [esp + 048h]
push edx
push 03E99999Ah
lea eax, [esp + 044h]
push eax
lea ecx, [esp + 070h]
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
inc ebp
cmp ebp, ebx
mov dword ptr [esp + 018h], ebp
jl near ptr loc_6dee00
loc_6dee95:
cmp dword ptr [esp + 0E0h], 1
je near ptr loc_6df3b9
cmp word ptr [esi + 022h], 01D7h
mov edx, dword ptr [edi]
mov eax, dword ptr [edi + 4]
mov ecx, dword ptr [edi + 8]
mov ebx, dword ptr [esp + 0F8h]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 024h], ecx
jne near ptr loc_6df36d
cmp ebx, 2
push 03E19999Ah
jge short loc_6deef7
lea eax, [esp + 0ACh]
loc_6deedb:
mov edx, dword ptr [esi + 014h]
push edx
push eax
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 020h]
call near ptr _vectorOpPlus
jmp near ptr loc_6df36d
loc_6deef7:
lea edx, [esp + 094h]
jmp near ptr loc_6df356
loc_6def03:
test byte ptr [esp + 0104h], 4
jne near ptr loc_6df3b9
fld dword ptr [esp + 0E8h]
fcomp dword ptr ds:[unk_858b10]
fnstsw ax
test ah, 041h
jne near ptr loc_6df0d5
mov ecx, dword ptr [esp + 028h]
push ecx
movzx edx, bl
push 0
push edx
push ebp
mov ecx, esi
call near ptr _ZN8CVehicle20AddWheelDirtAndWaterER9CColPointjhh
test eax, eax
je near ptr loc_6df0d5
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_6df0d5
push 03E99999Ah
push 03F800000h
push 03F333333h
push 03F000000h
push 03F800000h
push 03F666666h
push 03F666666h
lea ecx, [esp + 054h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
mov eax, dword ptr [esi + 0594h]
cmp eax, 9
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 03F000000h
mov dword ptr [esp + 014h], 040000000h
je short loc_6defcf
cmp eax, 2
je short loc_6defcf
cmp eax, 0Ah
jne short loc_6defe5
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 050h]
jmp short loc_6defdd
loc_6defcf:
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 048h]
loc_6defdd:
mov dword ptr [esp + 014h], 040400000h
loc_6defe5:
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push eax
lea ecx, [esi + 044h]
push ecx
lea edx, [esp + 024h]
push edx
call near ptr CVector__Scale_0
add esp, 0Ch
lea ecx, [esp + 01Ch]
call near ptr CVector__Magnitude
fmul dword ptr [esp + 014h]
call near ptr __ftol2
cmp eax, 1
mov ebx, 1
jl short loc_6df01a
mov ebx, eax
loc_6df01a:
xor ebp, ebp
test ebx, ebx
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 014h], ebp
jle near ptr loc_6df0d5
fild dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
jmp short loc_6df040
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6df040:
push 03F800000h
push 03F000000h
call near ptr randomf
fst dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858c20]
add esp, 4
lea eax, [esp + 020h]
lea ecx, [esp + 0C4h]
fst dword ptr [esp + 040h]
fstp dword ptr [esp + 03Ch]
fild dword ptr [esp + 018h]
fdiv dword ptr [esp + 01Ch]
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp]
push eax
push ecx
call near ptr CVector__Scale_0
push eax
lea edx, [esp + 064h]
push edi
push edx
call near ptr CVector__Sub
mov eax, dword ptr [esi + 012Ch]
add esp, 018h
push 0
push 03F19999Ah
push eax
push 0BF800000h
lea ecx, [esp + 048h]
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
push 03E99999Ah
lea edx, [esp + 044h]
push edx
lea eax, [esp + 070h]
push eax
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
inc ebp
cmp ebp, ebx
mov dword ptr [esp + 014h], ebp
jl near ptr loc_6df040
loc_6df0d5:
cmp dword ptr [esp + 0E0h], 1
je near ptr loc_6df3b9
cmp word ptr [esi + 022h], 01D7h
mov ecx, dword ptr [edi]
mov edx, dword ptr [edi + 4]
mov eax, dword ptr [edi + 8]
mov ebx, dword ptr [esp + 0F8h]
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
jne short loc_6df14e
cmp ebx, 2
push 03E19999Ah
jge short loc_6df130
mov ecx, dword ptr [esi + 014h]
push ecx
lea edx, [esp + 080h]
push edx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 020h]
call near ptr _vectorOpPlus
jmp short loc_6df14e
loc_6df130:
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esp + 08Ch]
push ecx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 020h]
call near ptr dummy_406D70
loc_6df14e:
mov al, byte ptr [esp + 028h]
test al, al
jne near ptr loc_6df3b9
mov edx, dword ptr [esi]
mov edi, dword ptr [esi + 014h]
xor eax, eax
mov al, bl
mov ecx, esi
and eax, 0FFFFFF01h
push eax
call dword ptr [edx + 0FCh]
mov edx, dword ptr [esp + 0FCh]
mov eax, dword ptr [edi + 014h]
push ecx
mov ecx, dword ptr [esp + 0104h]
fstp dword ptr [esp]
push ecx
mov ecx, dword ptr [edi + 010h]
push edx
push eax
push ecx
lea edx, [esp + 030h]
push edx
jmp near ptr loc_6df3ae
loc_6df197:
mov eax, dword ptr [esp + 028h]
push eax
movzx ecx, bl
push 1
push ecx
push ebp
mov ecx, esi
call near ptr _ZN8CVehicle20AddWheelDirtAndWaterER9CColPointjhh
test eax, eax
je near ptr loc_6df308
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_6df308
push 03F000000h
push 03F800000h
push 03F800000h
push 03F000000h
push 03F800000h
push 03F666666h
push 03F666666h
lea ecx, [esp + 054h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
lea ebp, [esi + 044h]
mov ecx, ebp
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858fcc]
fnstsw ax
test ah, 041h
jne short loc_6df211
mov dword ptr [esp + 044h], 03E99999Ah
mov dword ptr [esp + 048h], 03F000000h
loc_6df211:
mov eax, dword ptr [esi + 0594h]
cmp eax, 9
je short loc_6df244
cmp eax, 2
je short loc_6df244
cmp eax, 0Ah
jne short loc_6df252
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 050h]
jmp short loc_6df252
loc_6df244:
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 048h]
loc_6df252:
fld dword ptr [esi + 049Ch]
push ecx
fabs
fst dword ptr [esp + 01Ch]
fmul dword ptr [ebp]
fmul dword ptr ds:[unk_859ce4]
fstp dword ptr [esp]
push 0
call near ptr randomf
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 020h]
add esp, 4
fmul dword ptr [esi + 048h]
fmul dword ptr ds:[unk_859ce4]
fstp dword ptr [esp]
push 0
call near ptr randomf
fstp dword ptr [esp + 038h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
push 03F800000h
push 03F000000h
mov dword ptr [esp + 028h], edx
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 044h]
call near ptr randomf
fst dword ptr [esp + 050h]
mov edx, dword ptr [esi + 012Ch]
fmul dword ptr ds:[unk_858c20]
add esp, 010h
push 0
push 03F19999Ah
fst dword ptr [esp + 044h]
push edx
fstp dword ptr [esp + 044h]
push 0BF800000h
lea eax, [esp + 048h]
push eax
push 0
lea ecx, [esp + 044h]
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
push edi
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
loc_6df308:
cmp dword ptr [esp + 0E0h], 1
je near ptr loc_6df3b9
cmp word ptr [esi + 022h], 01D7h
mov edx, dword ptr [edi]
mov eax, dword ptr [edi + 4]
mov ecx, dword ptr [edi + 8]
mov ebx, dword ptr [esp + 0F8h]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 024h], ecx
jne short loc_6df36d
cmp ebx, 2
push 03E19999Ah
jge short loc_6df34f
lea eax, [esp + 0A0h]
jmp near ptr loc_6deedb
loc_6df34f:
lea edx, [esp + 0B8h]
loc_6df356:
mov ecx, dword ptr [esi + 014h]
push ecx
push edx
call near ptr CVector__Scale_0
add esp, 0Ch
lea ecx, [esp + 01Ch]
push eax
call near ptr dummy_406D70
loc_6df36d:
mov al, byte ptr [esp + 028h]
test al, al
jne short loc_6df3b9
mov eax, dword ptr [esi]
mov edi, dword ptr [esi + 014h]
xor ecx, ecx
mov cl, bl
and ecx, 0FFFFFF01h
push ecx
mov ecx, esi
call dword ptr [eax + 0FCh]
mov edx, dword ptr [esp + 0100h]
mov eax, dword ptr [esp + 0FCh]
push ecx
mov ecx, dword ptr [edi + 014h]
fstp dword ptr [esp]
push edx
mov edx, dword ptr [edi + 010h]
push eax
push ecx
lea eax, [esp + 02Ch]
push edx
push eax
loc_6df3ae:
add ebx, esi
push ebx
call near ptr _ZN10CSkidmarks11RegisterOneEjRK7CVectorff13eSkidmarkTypePbf
add esp, 01Ch
loc_6df3b9:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0C8h
ret 02Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
