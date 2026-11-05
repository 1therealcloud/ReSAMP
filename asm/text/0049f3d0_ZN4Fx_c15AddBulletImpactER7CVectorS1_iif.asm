.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CSurfaceData__getBulletFX:near
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN4Fx_c7AddWoodER7CVectorS1_if:near
extern _ZN4Fx_c9AddSparksER7CVectorS1_fiS0_hff:near
extern __ftol2:near
extern g_blendDistInv_:byte
extern g_fx:byte
extern g_surfaceInfos:byte
extern pSandFx:byte
extern pSmokeII_3_expandFx:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_85a6fc:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN4Fx_c15AddBulletImpactER7CVectorS1_iif
public loc_49f3f6
public loc_49f3fb
public loc_49f4df
public loc_49f4f0
public loc_49f534
public loc_49f576
public loc_49f5bc
public loc_49f5d7
public loc_49f5f0
public loc_49f65e
public loc_49f664
.text segment byte public use32 'CODE'
_ZN4Fx_c15AddBulletImpactER7CVectorS1_iif:
mov eax, dword ptr [esp + 0Ch]
sub esp, 028h
push ebx
push ebp
push esi
push edi
push eax
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__getBulletFX
mov esi, eax
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_49f3f6
add eax, 030h
jmp short loc_49f3fb
loc_49f3f6:
mov eax, offset unk_b6f02c
loc_49f3fb:
test esi, esi
fld dword ptr [eax]
mov edi, dword ptr [esp + 03Ch]
fsub dword ptr [edi]
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
je near ptr loc_49f65e
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85a6fc]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je near ptr loc_49f664
cmp esi, 1
jne near ptr loc_49f534
mov ebp, dword ptr [esp + 040h]
push 03F800000h
push 03ECCCCCDh
push esi
mov esi, dword ptr [esp + 054h]
sub esp, 0Ch
mov ecx, esp
push esi
mov dword ptr [esp + 02Ch], 0
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx], edx
mov dword ptr [esp + 030h], 0
mov eax, dword ptr [esp + 030h]
push 040400000h
mov dword ptr [ecx + 4], eax
mov dword ptr [esp + 038h], 0
mov edx, dword ptr [esp + 038h]
push ebp
mov dword ptr [ecx + 8], edx
push edi
mov ecx, offset g_fx
call near ptr _ZN4Fx_c9AddSparksER7CVectorS1_fiS0_hff
push 03D99999Ah
push 0
push 03ECCCCCDh
push 03E19999Ah
push 03F800000h
push 03F800000h
push 03F800000h
lea ecx, [esp + 038h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
cmp esi, 8
mov ebx, 2
jl short loc_49f4df
fld dword ptr [esp + 028h]
mov ebx, 1
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 028h]
loc_49f4df:
xor esi, esi
test ebx, ebx
mov dword ptr [esp + 048h], esi
jle near ptr loc_49f664
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_49f4f0:
mov eax, dword ptr [esp + 04Ch]
fild dword ptr [esp + 048h]
push 0
push 03F19999Ah
fmul dword ptr ds:[g_blendDistInv_]
push eax
push 0BF800000h
lea ecx, [esp + 02Ch]
push ecx
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
fstp dword ptr [esp]
push ebp
push edi
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
inc esi
cmp esi, ebx
mov dword ptr [esp + 048h], esi
jl short loc_49f4f0
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 014h
loc_49f534:
cmp esi, 2
je short loc_49f576
cmp esi, 4
je short loc_49f576
cmp esi, 3
jne near ptr loc_49f664
fild dword ptr [esp + 048h]
push 03F800000h
fmul dword ptr ds:[unk_858b8c]
call near ptr __ftol2
mov edx, dword ptr [esp + 044h]
push eax
push edx
push edi
mov ecx, offset g_fx
call near ptr _ZN4Fx_c7AddWoodER7CVectorS1_if
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 014h
loc_49f576:
push 03E99999Ah
push 0
push 03ECCCCCDh
push 03E19999Ah
push 03F11EB85h
push 03F2B851Fh
push 03F4F5C29h
lea ecx, [esp + 038h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
cmp esi, 4
jne short loc_49f5bc
mov dword ptr [esp + 024h], 03F19999Ah
mov dword ptr [esp + 020h], 03F19999Ah
mov dword ptr [esp + 01Ch], 03F19999Ah
loc_49f5bc:
cmp dword ptr [esp + 048h], 8
mov ebp, 4
jl short loc_49f5d7
fld dword ptr [esp + 028h]
mov ebp, 2
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 028h]
loc_49f5d7:
xor ebx, ebx
test ebp, ebp
mov dword ptr [esp + 048h], ebx
jle near ptr loc_49f664
mov esi, dword ptr [esp + 040h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_49f5f0:
fld dword ptr [esi]
mov eax, dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858c24]
push 0
push 03F19999Ah
push eax
fstp dword ptr [esp + 01Ch]
push 0BF800000h
fld dword ptr [esi + 4]
lea ecx, [esp + 02Ch]
fmul dword ptr ds:[unk_858c24]
push ecx
push ecx
mov ecx, dword ptr ds:[pSandFx]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esi + 8]
lea edx, [esp + 028h]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 030h]
fild dword ptr [esp + 060h]
fmul dword ptr ds:[g_blendDistInv_]
fstp dword ptr [esp]
push edx
push edi
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
inc ebx
cmp ebx, ebp
mov dword ptr [esp + 048h], ebx
jl short loc_49f5f0
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 014h
loc_49f65e:
fstp st(0)
fstp st(0)
fstp st(0)
loc_49f664:
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 014h
db 090h,090h
.text ends
end
