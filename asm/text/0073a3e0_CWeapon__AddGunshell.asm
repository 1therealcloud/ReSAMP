.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _rand:near
extern fOne:byte
extern g_blendDist_:byte
extern pGunshellFx:byte
extern random:near
extern unk_858628:byte
extern unk_858c7c:byte
extern unk_859934:byte
extern unk_862d50:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public CWeapon__AddGunshell
public loc_73a40f
public loc_73a41d
public loc_73a422
public loc_73a4e3
public loc_73a4fb
public loc_73a528
.text segment byte public use32 'CODE'
CWeapon__AddGunshell:
sub esp, 028h
push esi
mov esi, dword ptr [esp + 030h]
test esi, esi
push edi
mov edi, ecx
je near ptr loc_73a528
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je near ptr loc_73a528
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_73a40f
lea ecx, [esi + 4]
loc_73a40f:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_73a41d
add eax, 030h
jmp short loc_73a422
loc_73a41d:
mov eax, offset unk_b6f02c
loc_73a422:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858628]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je near ptr loc_73a528
mov eax, dword ptr [esp + 03Ch]
fld dword ptr [eax]
fmul dword ptr ds:[fOne]
fstp dword ptr [esp + 8]
fld dword ptr [eax + 4]
fmul dword ptr ds:[fOne]
fstp dword ptr [esp + 0Ch]
call near ptr _rand
mov dword ptr [esp + 034h], eax
fild dword ptr [esp + 034h]
push 014h
push -014h
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_859934]
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[unk_862d50]
fstp dword ptr [esp + 018h]
call near ptr random
mov eax, dword ptr [esp + 048h]
add esp, 8
push 03F800000h
push 03F800000h
push eax
push 03F800000h
push 03F000000h
push 03F000000h
push 03F000000h
lea ecx, [esp + 030h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
mov eax, dword ptr [edi]
cmp eax, 019h
je short loc_73a4e3
cmp eax, 01Bh
jne short loc_73a4fb
loc_73a4e3:
mov dword ptr [esp + 014h], 03F19999Ah
mov dword ptr [esp + 018h], 03DCCCCCDh
mov dword ptr [esp + 01Ch], 03DCCCCCDh
loc_73a4fb:
mov eax, dword ptr [esp + 038h]
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea ecx, [esp + 024h]
push ecx
mov ecx, dword ptr ds:[pGunshellFx]
push 0
lea edx, [esp + 020h]
push edx
push eax
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
loc_73a528:
pop edi
pop esi
add esp, 028h
ret 010h
.text ends
end
