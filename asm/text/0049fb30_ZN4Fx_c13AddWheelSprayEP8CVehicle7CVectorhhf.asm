.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern __ftol2:near
extern _rand:near
extern fOne:byte
extern pBoatsplashFx:byte
extern unk_85862c:byte
extern unk_858c58:byte
extern unk_858c7c:byte
extern unk_858c84:byte
extern unk_858ca4:byte
extern unk_858cc4:byte
extern unk_858fcc:byte
extern unk_859a44:byte
extern unk_85a6e8:byte
extern unk_85a700:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN4Fx_c13AddWheelSprayEP8CVehicle7CVectorhhf
public loc_49fb52
public loc_49fb57
public loc_49fbc5
public loc_49fbd6
public loc_49fbe6
public loc_49fbec
public loc_49fc2b
public loc_49fc5f
public loc_49fc99
public loc_49fcc0
public loc_49fcdd
public loc_49fce3
public loc_49fda9
public loc_49fdd1
public loc_49ff0d
public loc_49ff0f
.text segment byte public use32 'CODE'
_ZN4Fx_c13AddWheelSprayEP8CVehicle7CVectorhhf:
sub esp, 08Ch
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, eax
mov eax, dword ptr ds:[unk_b6f03c]
add esp, 8
test eax, eax
je short loc_49fb52
add eax, 030h
jmp short loc_49fb57
loc_49fb52:
mov eax, offset unk_b6f02c
loc_49fb57:
fld dword ptr [eax]
push ebx
fsub dword ptr [esp + 098h]
push esi
fld dword ptr [eax + 4]
push edi
fsub dword ptr [esp + 0A4h]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 0A8h]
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
jp near ptr loc_49ff0d
fcom dword ptr ds:[unk_85a700]
mov esi, dword ptr [esp + 09Ch]
fnstsw ax
test ah, 041h
jne short loc_49fbc5
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
fstp st(0)
xor eax, eax
mov al, byte ptr [esi + 022h]
add eax, edx
test al, 3
jmp short loc_49fbe6
loc_49fbc5:
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 041h
je short loc_49fbd6
test ecx, ecx
jne short loc_49fbec
loc_49fbd6:
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
xor ecx, ecx
mov cl, byte ptr [esi + 022h]
add ecx, edx
test cl, 1
loc_49fbe6:
jne near ptr loc_49ff0f
loc_49fbec:
fld dword ptr [esi + 04Ch]
mov bl, byte ptr [esp + 0ACh]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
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
fabs
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
je short loc_49fc2b
test bl, bl
je near ptr loc_49ff0f
loc_49fc2b:
push 0
push 03F800000h
push 0
push 03D4CCCCDh
push 03F800000h
push 03F800000h
push 03F800000h
lea ecx, [esp + 074h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
test bl, bl
je short loc_49fc5f
mov dword ptr [esp + 010h], 03F800000h
jmp short loc_49fcc0
loc_49fc5f:
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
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
db 0DCh,0C0h ; fadd st(0), st(0)
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_49fc99
mov dword ptr [esp + 010h], 03F800000h
jmp short loc_49fcc0
loc_49fc99:
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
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
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 010h]
loc_49fcc0:
mov al, byte ptr [esp + 0B0h]
fld dword ptr [esp + 010h]
test al, al
fadd dword ptr ds:[fOne]
je short loc_49fcdd
fmul dword ptr ds:[unk_858cc4]
jmp short loc_49fce3
loc_49fcdd:
fmul dword ptr ds:[unk_858fcc]
loc_49fce3:
fstp dword ptr [esp + 064h]
mov dword ptr [esp + 070h], 03DA3D70Ah
fld dword ptr [esp + 010h]
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 010h]
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_858ca4]
fsub dword ptr [esp + 0Ch]
fstp dword ptr [esp + 014h]
call near ptr _rand
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_858ca4]
fsub dword ptr [esp + 014h]
fmulp st(1), st(0)
fadd dword ptr [esp + 014h]
fld st(0)
fmul dword ptr [esi + 044h]
fstp dword ptr [esp + 01Ch]
fld st(0)
fmul dword ptr [esi + 048h]
fstp dword ptr [esp + 020h]
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esp + 024h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 044h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 048h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 04Ch]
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
call near ptr __ftol2
cmp eax, 1
mov ebx, 1
jl short loc_49fda9
mov ebx, eax
loc_49fda9:
xor edi, edi
test ebx, ebx
mov dword ptr [esp + 0Ch], ebx
mov dword ptr [esp + 018h], edi
jle near ptr loc_49ff0f
fild dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 0B8h]
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 018h]
loc_49fdd1:
fld dword ptr [esp + 018h]
fmul dword ptr [esi + 044h]
fld dword ptr [esp + 018h]
fmul dword ptr [esi + 048h]
fld dword ptr [esp + 018h]
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esp + 098h]
fild dword ptr [esp + 01Ch]
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 078h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 098h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 078h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 02Ch]
fxch st(1)
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 030h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 0A4h]
fsub dword ptr [esp + 02Ch]
fld dword ptr [esp + 0A8h]
fsub dword ptr [esp + 030h]
fld dword ptr [esp + 0ACh]
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 08Ch]
fxch st(1)
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
mov dword ptr [esp + 050h], edx
mov edx, dword ptr [esp + 020h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 08Ch]
mov eax, dword ptr [esp + 03Ch]
fadd dword ptr ds:[unk_858c84]
mov dword ptr [esp + 054h], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 044h], edx
fstp dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 040h]
mov dword ptr [esp + 058h], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 048h], eax
mov dword ptr [esp + 04Ch], ecx
call near ptr _rand
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
push 0
push 03F19999Ah
push ebp
fmul dword ptr ds:[unk_858c7c]
push 0BF800000h
lea edx, [esp + 06Ch]
push edx
fadd dword ptr ds:[fOne]
push 0
lea eax, [esp + 05Ch]
push eax
fmul dword ptr [esp + 030h]
lea ecx, [esp + 06Ch]
push ecx
mov ecx, dword ptr ds:[pBoatsplashFx]
fadd dword ptr [esp + 06Ch]
fstp dword ptr [esp + 06Ch]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
inc edi
mov dword ptr [esp + 01Ch], edi
cmp edi, ebx
jl near ptr loc_49fdd1
pop ebp
pop edi
pop esi
pop ebx
add esp, 08Ch
ret 01Ch
loc_49ff0d:
fstp st(0)
loc_49ff0f:
pop edi
pop esi
pop ebx
add esp, 08Ch
ret 01Ch
db 090h,090h,090h,090h,090h
.text ends
end
