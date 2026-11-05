.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern pSmokeII_3_expandFx:byte
extern unk_85a6e8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN4Fx_c14AddPunchImpactER7CVectorS1_i
public loc_49f681
public loc_49f686
public loc_49f73a
.text segment byte public use32 'CODE'
_ZN4Fx_c14AddPunchImpactER7CVectorS1_i:
mov eax, dword ptr ds:[unk_b6f03c]
sub esp, 01Ch
test eax, eax
je short loc_49f681
add eax, 030h
jmp short loc_49f686
loc_49f681:
mov eax, offset unk_b6f02c
loc_49f686:
fld dword ptr [eax]
push esi
mov esi, dword ptr [esp + 024h]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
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
je short loc_49f73a
push edi
push 03DCCCCCDh
push 0
push 03DCCCCCDh
push 03ECCCCCDh
push 03F800000h
push 03F800000h
push 03F800000h
lea ecx, [esp + 024h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
mov edi, dword ptr [esp + 02Ch]
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea eax, [esp + 018h]
push eax
push 0
push edi
push esi
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea ecx, [esp + 018h]
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
push 03D4CCCCDh
push edi
push esi
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
pop edi
loc_49f73a:
pop esi
add esp, 01Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
