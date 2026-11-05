.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN17CVehicleModelInfo21ms_vehicleColourTableE:byte
extern _ZN4Fx_c9AddDebrisER7CVectorR6RwRGBAfi:near
extern _ZN4Fx_c9AddSparksER7CVectorS1_fiS0_hff:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _ZN7CVector15NormaliseAndMagEv:near
extern __ftol2:near
extern g_fx:byte
extern pSmokehugeFx:byte
extern unk_858620:byte
extern unk_858b90:byte
extern unk_858cb0:byte
extern unk_859004:byte
public _ZN11CAutomobile28dmgDrawCarCollidingParticlesERK7CVectorf11eWeaponType
public loc_6a6e93
public loc_6a6ee4
public loc_6a6f21
public loc_6a6f24
public loc_6a6f88
public loc_6a6f90
public loc_6a6fc0
public loc_6a7081
.text segment byte public use32 'CODE'
_ZN11CAutomobile28dmgDrawCarCollidingParticlesERK7CVectorf11eWeaponType:
sub esp, 04Ch
push ebx
push ebp
push esi
push edi
mov edi, ecx
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je near ptr loc_6a7081
fld dword ptr [esp + 064h]
call near ptr __ftol2
mov ebx, dword ptr [esp + 060h]
mov ebp, eax
mov eax, dword ptr [esp + 068h]
test eax, eax
je near ptr loc_6a6e93
cmp eax, 0Eh
je near ptr loc_6a6e93
lea esi, [edi + 044h]
mov eax, esi
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
lea ecx, [esp + 010h]
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
call near ptr _ZN7CVector15NormaliseAndMagEv
push 03F800000h
push 03E99999Ah
push 1
mov ecx, ebx
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 034h], edx
sub esp, 0Ch
mov dword ptr [esp + 044h], eax
mov eax, dword ptr [esi]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esi + 8]
mov dword ptr [esp + 048h], ecx
mov ecx, dword ptr [esi + 4]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov eax, 066666667h
imul ebp
sar edx, 2
mov ecx, edx
shr ecx, 01Fh
lea edx, [edx + ecx*1 + 4]
and edx, 03Fh
fmul dword ptr ds:[unk_859004]
push edx
lea ecx, [esp + 02Ch]
lea edx, [esp + 044h]
fstp dword ptr [esp + 080h]
mov eax, dword ptr [esp + 080h]
push eax
push ecx
push edx
mov ecx, offset g_fx
call near ptr _ZN4Fx_c9AddSparksER7CVectorS1_fiS0_hff
loc_6a6e93:
push 03DCCCCCDh
push 03F800000h
push 03ECCCCCDh
push 03F19999Ah
push 03ECCCCCDh
push 03ECCCCCDh
push 03ECCCCCDh
lea ecx, [esp + 05Ch]
call near ptr _ZN11FxPrtMult_cC2Efffffff
mov eax, dword ptr [edi + 014h]
test eax, eax
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 0
lea ecx, [eax + 030h]
jne short loc_6a6ee4
lea ecx, [edi + 4]
loc_6a6ee4:
test eax, eax
fld dword ptr [ebx]
fsub dword ptr [ecx]
fld dword ptr [ebx + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [ebx + 8]
fsub dword ptr [ecx + 8]
fstp dword ptr [esp + 018h]
fxch st(1)
fmul dword ptr ds:[unk_858cb0]
fstp dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858cb0]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858cb0]
je short loc_6a6f21
add eax, 030h
jmp short loc_6a6f24
loc_6a6f21:
lea eax, [edi + 4]
loc_6a6f24:
fadd dword ptr [eax + 8]
fld dword ptr [esp + 02Ch]
fadd dword ptr [eax + 4]
fld dword ptr [esp + 028h]
fadd dword ptr [eax]
fstp dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
fstp dword ptr [esp + 024h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [edi + 044h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [edi + 048h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [edi + 04Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fmul dword ptr ds:[unk_858b90]
call near ptr __ftol2
cmp eax, 1
jge short loc_6a6f88
mov eax, 1
loc_6a6f88:
test eax, eax
jle short loc_6a6fc0
mov esi, eax
mov edi, edi
loc_6a6f90:
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea eax, [esp + 050h]
push eax
push 0
lea ecx, [esp + 04Ch]
push ecx
mov ecx, dword ptr ds:[pSmokehugeFx]
lea edx, [esp + 038h]
push edx
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
dec esi
jne short loc_6a6f90
loc_6a6fc0:
fld dword ptr [edi + 04Ch]
fld dword ptr [edi + 048h]
fld dword ptr [edi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858620]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne near ptr loc_6a7081
movzx eax, byte ptr [edi + 0434h]
mov ecx, dword ptr [eax*4 + _ZN17CVehicleModelInfo21ms_vehicleColourTableE]
movzx edx, cl
mov dword ptr [esp + 068h], edx
mov dword ptr [esp + 064h], ecx
fild dword ptr [esp + 068h]
fmul dword ptr [edi + 012Ch]
call near ptr __ftol2
mov byte ptr [esp + 064h], al
movzx eax, byte ptr [esp + 065h]
mov dword ptr [esp + 068h], eax
fild dword ptr [esp + 068h]
fmul dword ptr [edi + 012Ch]
call near ptr __ftol2
movzx ecx, byte ptr [esp + 066h]
mov dword ptr [esp + 068h], ecx
mov byte ptr [esp + 065h], al
fild dword ptr [esp + 068h]
fmul dword ptr [edi + 012Ch]
call near ptr __ftol2
mov byte ptr [esp + 066h], al
mov eax, 051EB851Fh
imul ebp
sar edx, 5
mov eax, edx
shr eax, 01Fh
lea ecx, [edx + eax*1 + 1]
push ecx
push 03D75C28Fh
lea edx, [esp + 06Ch]
push edx
lea eax, [esp + 028h]
push eax
mov ecx, offset g_fx
call near ptr _ZN4Fx_c9AddDebrisER7CVectorR6RwRGBAfi
loc_6a7081:
pop edi
pop esi
pop ebp
pop ebx
add esp, 04Ch
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
