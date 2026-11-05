.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern g_blendDistInv_:byte
extern pSmokeII_3_expandFx:byte
extern unk_85a6e8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN4Fx_c12AddTyreBurstER7CVectorS1_
public loc_49f311
public loc_49f316
public loc_49f383
public loc_49f3c0
.text segment byte public use32 'CODE'
_ZN4Fx_c12AddTyreBurstER7CVectorS1_:
mov eax, dword ptr ds:[unk_b6f03c]
sub esp, 01Ch
test eax, eax
je short loc_49f311
add eax, 030h
jmp short loc_49f316
loc_49f311:
mov eax, offset unk_b6f02c
loc_49f316:
fld dword ptr [eax]
push edi
mov edi, dword ptr [esp + 024h]
fsub dword ptr [edi]
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
fld st(2)
fmul st(0), st(3)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85a6e8]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_49f3c0
push ebx
push esi
push 03DCCCCCDh
push 0
push 03DF5C28Fh
push 03ECCCCCDh
push 03F800000h
push 03F800000h
push 03F800000h
lea ecx, [esp + 028h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
mov ebx, dword ptr [esp + 030h]
xor esi, esi
mov dword ptr [esp + 02Ch], esi
loc_49f383:
fild dword ptr [esp + 02Ch]
push 0
push 03F19999Ah
push 03F99999Ah
fmul dword ptr ds:[g_blendDistInv_]
push 0BF800000h
lea eax, [esp + 01Ch]
push eax
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
fstp dword ptr [esp]
push ebx
push edi
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
inc esi
cmp esi, 4
mov dword ptr [esp + 02Ch], esi
jl short loc_49f383
pop esi
pop ebx
loc_49f3c0:
pop edi
add esp, 01Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
