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
extern g_blendDistInv_:byte
extern pSandFx:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c20:byte
extern unk_858c7c:byte
extern unk_858c84:byte
extern unk_858c98:byte
extern unk_858ca0:byte
extern unk_858cb0:byte
extern unk_858cc4:byte
extern unk_858ce8:byte
extern unk_859a44:byte
extern unk_85a6e8:byte
extern unk_85a708:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN4Fx_c12AddWheelDustEP8CVehicle7CVectorhf
public loc_4a09e2
public loc_4a09e7
public loc_4a0a60
public loc_4a0a65
public loc_4a0a93
public loc_4a0a96
public loc_4a0a9c
public loc_4a0ade
public loc_4a0b16
public loc_4a0b39
public loc_4a0b82
public loc_4a0b98
public loc_4a0baa
public loc_4a0c06
public loc_4a0c40
public loc_4a0d5c
public loc_4a0d60
.text segment byte public use32 'CODE'
_ZN4Fx_c12AddWheelDustEP8CVehicle7CVectorhf:
sub esp, 058h
push esi
push 0
push -1
mov esi, ecx
call near ptr _Z17FindPlayerVehicleib
mov edx, eax
mov eax, dword ptr ds:[unk_b6f03c]
add esp, 8
test eax, eax
je short loc_4a09e2
add eax, 030h
jmp short loc_4a09e7
loc_4a09e2:
mov eax, offset unk_b6f02c
loc_4a09e7:
fld dword ptr [eax]
fsub dword ptr [esp + 064h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 068h]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 06Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 4]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_85a6e8]
fnstsw ax
test ah, 041h
jp near ptr loc_4a0d60
mov eax, dword ptr [esi + 054h]
cmp eax, 1
mov esi, dword ptr [esp + 060h]
jl short loc_4a0a65
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add ecx, eax
test cl, 1
jne near ptr loc_4a0d60
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 041h
je short loc_4a0a60
test edx, edx
jne short loc_4a0a9c
loc_4a0a60:
test cl, 3
jmp short loc_4a0a96
loc_4a0a65:
test eax, eax
jne short loc_4a0a9c
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add ecx, eax
test cl, 3
jne near ptr loc_4a0d60
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 041h
je short loc_4a0a93
test edx, edx
jne short loc_4a0a9c
loc_4a0a93:
test cl, 7
loc_4a0a96:
jne near ptr loc_4a0d60
loc_4a0a9c:
push 0
push 0
push 03F800000h
push 03F000000h
push 03E9EB852h
push 03EE147AEh
push 03F028F5Ch
lea ecx, [esp + 05Ch]
call near ptr _ZN11FxPrtMult_cC2Efffffff
fld dword ptr [esi + 049Ch]
mov al, byte ptr [esp + 070h]
test al, al
fabs
fstp dword ptr [esp + 060h]
je short loc_4a0ade
fld dword ptr ds:[fOne]
jmp short loc_4a0b39
loc_4a0ade:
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
jne short loc_4a0b16
fld dword ptr ds:[fOne]
jmp short loc_4a0b39
loc_4a0b16:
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
loc_4a0b39:
fld dword ptr ds:[g_blendDistInv_]
mov eax, dword ptr [esi + 0594h]
cmp eax, 0Ah
fmul st(0), st(1)
fadd dword ptr ds:[unk_858b1c]
fstp dword ptr [esp + 058h]
fld dword ptr ds:[unk_858c20]
fmul st(0), st(1)
fadd dword ptr ds:[unk_858b1c]
fstp dword ptr [esp + 050h]
fld dword ptr ds:[unk_858ce8]
jne short loc_4a0b82
fstp st(0)
fld dword ptr ds:[unk_858ca0]
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858c84]
jmp short loc_4a0baa
loc_4a0b82:
cmp eax, 9
je short loc_4a0b98
cmp eax, 2
je short loc_4a0b98
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858cb0]
jmp short loc_4a0baa
loc_4a0b98:
fstp st(0)
fld dword ptr ds:[unk_858ca0]
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858b8c]
loc_4a0baa:
fstp dword ptr [esp + 050h]
push ebx
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edi
fmul dword ptr [esi + 044h]
fstp dword ptr [esp + 018h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 048h]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 04Ch]
fst dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fsqrt
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
cmp eax, 1
mov ebx, 1
jl short loc_4a0c06
mov ebx, eax
loc_4a0c06:
xor edi, edi
test ebx, ebx
mov dword ptr [esp + 078h], ebx
mov dword ptr [esp + 0Ch], edi
jle near ptr loc_4a0d5c
fadd dword ptr ds:[unk_858c98]
push ebp
mov ebp, dword ptr [esp + 080h]
fsub dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 07Ch]
fstp dword ptr [esp + 018h]
jmp short loc_4a0c40
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4a0c40:
fld dword ptr [esp + 06Ch]
fmul dword ptr [esi + 044h]
fmul dword ptr ds:[unk_85a708]
fstp dword ptr [esp + 080h]
call near ptr _rand
mov dword ptr [esp + 07Ch], eax
fild dword ptr [esp + 07Ch]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 080h]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 06Ch]
fmul dword ptr [esi + 048h]
fmul dword ptr ds:[unk_85a708]
fstp dword ptr [esp + 080h]
call near ptr _rand
mov dword ptr [esp + 07Ch], eax
fild dword ptr [esp + 07Ch]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 080h]
fstp dword ptr [esp + 038h]
call near ptr _rand
mov dword ptr [esp + 07Ch], eax
fild dword ptr [esp + 07Ch]
push 0
push 03F333333h
push ebp
fmul dword ptr ds:[unk_858c7c]
push 0BF800000h
lea edx, [esp + 05Ch]
push edx
fmul dword ptr [esp + 028h]
push 0
lea eax, [esp + 04Ch]
fadd dword ptr ds:[unk_858cc4]
push eax
lea ecx, [esp + 05Ch]
fstp dword ptr [esp + 058h]
push ecx
fild dword ptr [esp + 030h]
mov ecx, dword ptr ds:[pSandFx]
fdiv dword ptr [esp + 038h]
fsubr dword ptr ds:[fOne]
fld dword ptr [esp + 03Ch]
fmul st(0), st(1)
fld dword ptr [esp + 040h]
fmul st(0), st(2)
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 044h]
fmul st(0), st(2)
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 090h]
fsub st(0), st(1)
fstp dword ptr [esp + 060h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 094h]
fsub dword ptr [esp + 04Ch]
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 098h]
fsub dword ptr [esp + 050h]
fstp dword ptr [esp + 068h]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
inc edi
cmp edi, ebx
mov dword ptr [esp + 010h], edi
jl near ptr loc_4a0c40
pop ebp
pop edi
pop ebx
pop esi
add esp, 058h
ret 018h
loc_4a0d5c:
pop edi
fstp st(0)
pop ebx
loc_4a0d60:
pop esi
add esp, 058h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
