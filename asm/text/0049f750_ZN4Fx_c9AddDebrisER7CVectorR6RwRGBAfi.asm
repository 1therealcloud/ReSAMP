.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c10EnablePrimEih:near
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Ev:near
extern _rand:near
extern fOne:byte
extern g_blendDist_:byte
extern pCardebrisFx:byte
extern unk_858b8c:byte
extern unk_858c7c:byte
extern unk_858c80:byte
extern unk_858ca0:byte
extern unk_858fc4:byte
extern unk_858fcc:byte
extern unk_859a3c:byte
extern unk_85a6e8:byte
extern unk_a9ade4:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN4Fx_c9AddDebrisER7CVectorR6RwRGBAfi
public loc_49f761
public loc_49f766
public loc_49f850
public loc_49f95b
public loc_49f95c
.text segment byte public use32 'CODE'
_ZN4Fx_c9AddDebrisER7CVectorR6RwRGBAfi:
mov eax, dword ptr ds:[unk_b6f03c]
sub esp, 028h
test eax, eax
je short loc_49f761
add eax, 030h
jmp short loc_49f766
loc_49f761:
mov eax, offset unk_b6f02c
loc_49f766:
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
je near ptr loc_49f95c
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
jle near ptr loc_49f95b
mov edi, edi
loc_49f850:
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
mov ecx, dword ptr ds:[pCardebrisFx]
mov dword ptr [esp + 034h], eax
fild dword ptr [esp + 034h]
push 0
push 0
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858fcc]
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[unk_858ca0]
fstp dword ptr [esp + 018h]
call near ptr _ZN10FxSystem_c10EnablePrimEih
mov ecx, dword ptr ds:[pCardebrisFx]
push 0
push 1
call near ptr _ZN10FxSystem_c10EnablePrimEih
mov ecx, dword ptr ds:[pCardebrisFx]
push 0
push 2
call near ptr _ZN10FxSystem_c10EnablePrimEih
mov ecx, dword ptr ds:[pCardebrisFx]
push 0
push 3
call near ptr _ZN10FxSystem_c10EnablePrimEih
mov edx, dword ptr ds:[unk_a9ade4]
mov ecx, dword ptr ds:[pCardebrisFx]
push 1
push edx
call near ptr _ZN10FxSystem_c10EnablePrimEih
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea eax, [esp + 024h]
push eax
push 0
lea ecx, [esp + 020h]
push ecx
mov ecx, dword ptr ds:[pCardebrisFx]
push esi
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
mov edx, dword ptr ds:[unk_a9ade4]
inc edx
and edx, 3
dec edi
mov dword ptr ds:[unk_a9ade4], edx
jne near ptr loc_49f850
loc_49f95b:
pop edi
loc_49f95c:
pop esi
add esp, 028h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
