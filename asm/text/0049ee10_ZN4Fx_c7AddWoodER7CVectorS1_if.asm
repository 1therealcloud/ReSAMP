.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _rand:near
extern g_fx:byte
extern unk_858b90:byte
extern unk_858c24:byte
extern unk_858ca0:byte
extern unk_858cb0:byte
extern unk_858cec:byte
extern unk_858fc4:byte
extern unk_859020:byte
extern unk_85a6e8:byte
extern unk_85a6ec:byte
extern unk_85a6f0:byte
extern unk_85a6f4:byte
extern unk_85a6f8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN4Fx_c7AddWoodER7CVectorS1_if
public loc_49ee21
public loc_49ee26
public loc_49eea0
public loc_49f02d
public loc_49f02e
.text segment byte public use32 'CODE'
_ZN4Fx_c7AddWoodER7CVectorS1_if:
mov eax, dword ptr ds:[unk_b6f03c]
sub esp, 028h
test eax, eax
je short loc_49ee21
add eax, 030h
jmp short loc_49ee26
loc_49ee21:
mov eax, offset unk_b6f02c
loc_49ee26:
fld dword ptr [eax]
push ebx
mov ebx, dword ptr [esp + 030h]
fsub dword ptr [ebx]
fld dword ptr [eax + 4]
fsub dword ptr [ebx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ebx + 8]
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
je near ptr loc_49f02e
push edi
push 03F800000h
push 0
push 03E99999Ah
push 03F800000h
push 0
push 03E800000h
push 03F000000h
lea ecx, [esp + 030h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
mov edi, dword ptr [esp + 03Ch]
test edi, edi
jle near ptr loc_49f02d
push ebp
mov ebp, dword ptr [esp + 044h]
push esi
mov esi, dword ptr [esp + 040h]
nop
loc_49eea0:
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 03Ch], edx
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[unk_85a6f8]
fadd dword ptr ds:[unk_859020]
fstp dword ptr [esp + 01Ch]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 03Ch], edx
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[unk_85a6f4]
fadd dword ptr ds:[unk_85a6f0]
fstp dword ptr [esp + 020h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 03Ch], edx
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[unk_85a6ec]
fadd dword ptr ds:[unk_858cec]
fstp dword ptr [esp + 024h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 03Ch], edx
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[unk_858c24]
fadd dword ptr ds:[unk_858cb0]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esi]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 010h]
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 014h]
fld dword ptr [esi + 8]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 018h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 03Ch], edx
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[unk_858b90]
fsub dword ptr ds:[unk_858ca0]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 03Ch], edx
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[unk_858b90]
fsub dword ptr ds:[unk_858ca0]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov ecx, dword ptr ds:[g_fx]
push 0
push 03F19999Ah
push ebp
push 0BF800000h
lea eax, [esp + 020h]
mov dword ptr [esp + 04Ch], edx
fild dword ptr [esp + 04Ch]
lea edx, [esp + 02Ch]
push edx
push 0
fmul dword ptr ds:[unk_858fc4]
push eax
push ebx
fmul dword ptr ds:[unk_858b90]
fsub dword ptr ds:[unk_858ca0]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
dec edi
jne near ptr loc_49eea0
pop esi
pop ebp
loc_49f02d:
pop edi
loc_49f02e:
pop ebx
add esp, 028h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
