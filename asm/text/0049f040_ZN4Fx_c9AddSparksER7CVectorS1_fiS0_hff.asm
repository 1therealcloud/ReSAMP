.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _rand:near
extern fOne:byte
extern g_blendDistInv_:byte
extern pSparkFx:byte
extern pSpark_2Fx:byte
extern unk_858c7c:byte
extern unk_858c98:byte
extern unk_8599d4:byte
extern unk_85a6fc:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN4Fx_c9AddSparksER7CVectorS1_fiS0_hff
public loc_49f051
public loc_49f056
public loc_49f0ad
public loc_49f166
public loc_49f2d3
public loc_49f2f6
public loc_49f2f8
.text segment byte public use32 'CODE'
_ZN4Fx_c9AddSparksER7CVectorS1_fiS0_hff:
mov eax, dword ptr ds:[unk_b6f03c]
sub esp, 064h
test eax, eax
je short loc_49f051
add eax, 030h
jmp short loc_49f056
loc_49f051:
mov eax, offset unk_b6f02c
loc_49f056:
fld dword ptr [eax]
push ebp
push esi
mov esi, dword ptr [esp + 070h]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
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
fcom dword ptr ds:[unk_85a6fc]
fnstsw ax
test ah, 041h
je near ptr loc_49f2f6
fcomp dword ptr ds:[unk_8599d4]
fnstsw ax
test ah, 041h
jne short loc_49f0ad
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 1
jne near ptr loc_49f2f8
loc_49f0ad:
fld dword ptr [esp + 094h]
push ecx
fmul dword ptr ds:[unk_858c98]
lea ecx, [esp + 054h]
fstp dword ptr [esp]
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 03F800000h
push 03F800000h
call near ptr _ZN11FxPrtMult_cC2Efffffff
fld dword ptr [esp + 080h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [esp + 07Ch]
xor ebp, ebp
test eax, eax
fstp dword ptr [esp + 020h]
mov dword ptr [esp + 8], ebp
fld dword ptr [esp + 084h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 088h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 028h]
jle near ptr loc_49f2f8
fild dword ptr [esp + 07Ch]
push ebx
mov bl, byte ptr [esp + 090h]
push edi
mov edi, dword ptr [esp + 07Ch]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 098h]
fchs
fstp dword ptr [esp + 078h]
mov eax, dword ptr [esp + 078h]
fld dword ptr [esp + 098h]
mov dword ptr [esp + 088h], eax
fsub dword ptr [esp + 088h]
fstp dword ptr [esp + 018h]
loc_49f166:
fild dword ptr [esp + 010h]
mov ecx, edi
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
fdiv dword ptr [esp + 014h]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 078h]
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 09Ch], edx
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 094h]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
mov eax, dword ptr [esp + 078h]
mov dword ptr [esp + 07Ch], eax
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 098h]
fsub dword ptr [esp + 09Ch]
fmulp st(1), st(0)
fadd dword ptr [esp + 09Ch]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 098h]
fsub dword ptr [esp + 07Ch]
fmulp st(1), st(0)
fadd dword ptr [esp + 07Ch]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 018h]
fadd dword ptr [esp + 088h]
fadd dword ptr [esp + 024h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 080h]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 080h]
fstp dword ptr [esp + 038h]
fmul dword ptr [esp + 080h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 094h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 094h]
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 094h]
fstp dword ptr [esp + 054h]
fld dword ptr [esi]
fsub st(0), st(2)
fstp dword ptr [esp + 040h]
fld dword ptr [esi + 4]
fsub st(0), st(1)
fstp dword ptr [esp + 044h]
fstp st(0)
fstp st(0)
fld dword ptr [esi + 8]
fsub dword ptr [esp + 054h]
test bl, bl
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 0A4h]
lea ecx, [esp + 068h]
fmul dword ptr ds:[g_blendDistInv_]
push ecx
push ecx
mov ecx, dword ptr ds:[pSparkFx]
fstp dword ptr [esp]
lea edx, [esp + 04Ch]
lea eax, [esp + 058h]
push edx
push eax
jne short loc_49f2d3
mov ecx, dword ptr ds:[pSpark_2Fx]
loc_49f2d3:
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
mov eax, dword ptr [esp + 084h]
inc ebp
cmp ebp, eax
mov dword ptr [esp + 010h], ebp
jl near ptr loc_49f166
pop edi
pop ebx
pop esi
pop ebp
add esp, 064h
ret 028h
loc_49f2f6:
fstp st(0)
loc_49f2f8:
pop esi
pop ebp
add esp, 064h
ret 028h
.text ends
end
