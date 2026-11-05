.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Ev:near
extern _rand:near
extern fOne:byte
extern g_blendDist_:byte
extern pGlassFx:byte
extern unk_858b8c:byte
extern unk_858c7c:byte
extern unk_858c80:byte
extern unk_858ca0:byte
extern unk_858fc4:byte
extern unk_858fcc:byte
extern unk_859a3c:byte
extern unk_85a6e8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN4Fx_c8AddGlassER7CVectorR6RwRGBAfi
public loc_49f981
public loc_49f986
public loc_49fa70
public loc_49fb1b
public loc_49fb1c
.text segment byte public use32 'CODE'
_ZN4Fx_c8AddGlassER7CVectorR6RwRGBAfi:
mov eax, dword ptr ds:[unk_b6f03c]
sub esp, 028h
test eax, eax
je short loc_49f981
add eax, 030h
jmp short loc_49f986
loc_49f981:
mov eax, offset unk_b6f02c
loc_49f986:
fld dword ptr [eax]
push esi
mov esi, dword ptr [esp + 030h]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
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
je near ptr loc_49fb1c
push edi
lea ecx, [esp + 014h]
call near ptr _ZN11FxPrtMult_cC2Ev
mov eax, dword ptr [esp + 038h]
movzx ecx, byte ptr [eax]
movzx edx, byte ptr [eax + 1]
mov dword ptr [esp + 034h], ecx
movzx ecx, byte ptr [eax + 2]
fild dword ptr [esp + 034h]
mov dword ptr [esp + 034h], edx
movzx edx, byte ptr [eax + 3]
fmul dword ptr ds:[unk_859a3c]
mov eax, dword ptr [esp + 03Ch]
fstp dword ptr [esp + 014h]
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 034h]
mov dword ptr [esp + 034h], ecx
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 034h]
mov dword ptr [esp + 034h], edx
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 034h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 020h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov edi, dword ptr [esp + 040h]
test edi, edi
mov dword ptr [esp + 02Ch], 03E4CCCCDh
mov dword ptr [esp + 034h], edx
fild dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858fc4]
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 028h]
jle near ptr loc_49fb1b
mov edi, edi
loc_49fa70:
call near ptr _rand
mov dword ptr [esp + 034h], eax
fild dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858b8c]
fmul dword ptr ds:[g_blendDist_]
fsub dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 8]
call near ptr _rand
mov dword ptr [esp + 034h], eax
fild dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858b8c]
fmul dword ptr ds:[g_blendDist_]
fsub dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 0Ch]
call near ptr _rand
mov ecx, dword ptr ds:[pGlassFx]
mov dword ptr [esp + 034h], eax
fild dword ptr [esp + 034h]
push 0
push 03F19999Ah
push 03F99999Ah
fmul dword ptr ds:[unk_858c7c]
push 0BF800000h
lea edx, [esp + 024h]
push edx
fmul dword ptr ds:[unk_858fcc]
push 0
lea eax, [esp + 020h]
fmul dword ptr ds:[g_blendDist_]
push eax
push esi
fadd dword ptr ds:[unk_858ca0]
fstp dword ptr [esp + 030h]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
dec edi
jne near ptr loc_49fa70
loc_49fb1b:
pop edi
loc_49fb1c:
pop esi
add esp, 028h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
