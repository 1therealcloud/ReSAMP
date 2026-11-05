.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _rand:near
extern pSplashFx:byte
extern unk_858628:byte
extern unk_858b1c:byte
extern unk_858c7c:byte
extern unk_858cc4:byte
extern unk_858ce8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public sub_5e3630
public loc_5e3653
public loc_5e3658
public loc_5e36b2
public loc_5e37bb
.text segment byte public use32 'CODE'
sub_5e3630:
sub esp, 044h
push esi
mov ecx, ebx
mov esi, eax
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je near ptr loc_5e37bb
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_5e3653
add eax, 030h
jmp short loc_5e3658
loc_5e3653:
mov eax, offset unk_b6f02c
loc_5e3658:
fld dword ptr [edi]
fsub dword ptr [eax]
fld dword ptr [edi + 4]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858628]
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je near ptr loc_5e37bb
push 03E19999Ah
push 0
push 03E19999Ah
push 03DCCCCCDh
push 03F800000h
push 03F800000h
push 03F800000h
lea ecx, [esp + 048h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
test esi, esi
jle near ptr loc_5e37bb
loc_5e36b2:
mov eax, edi
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], ecx
mov dword ptr [esp + 0Ch], edx
mov dword ptr [esp + 010h], eax
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858cc4]
fadd dword ptr [esp + 8]
fsub dword ptr ds:[unk_858b1c]
fstp dword ptr [esp + 8]
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
mov eax, dword ptr [ebx + 014h]
add eax, 010h
mov dword ptr [esp + 014h], 0
fmul dword ptr ds:[unk_858c7c]
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
push 0
fmul dword ptr ds:[unk_858cc4]
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
fadd dword ptr [esp + 01Ch]
lea ecx, [esp + 03Ch]
push ecx
fsub dword ptr ds:[unk_858b1c]
mov ecx, dword ptr ds:[pSplashFx]
push 0
lea edx, [esp + 02Ch]
fstp dword ptr [esp + 024h]
push edx
fld dword ptr [eax + 8]
fmul dword ptr ds:[unk_858ce8]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_858ce8]
fld dword ptr [eax]
lea eax, [esp + 024h]
fmul dword ptr ds:[unk_858ce8]
push eax
fstp dword ptr [esp + 040h]
fstp dword ptr [esp + 044h]
fstp dword ptr [esp + 048h]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea ecx, [esp + 03Ch]
push ecx
mov ecx, dword ptr ds:[pSplashFx]
push 0
lea edx, [esp + 038h]
push edx
lea eax, [esp + 024h]
push eax
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
dec esi
jne near ptr loc_5e36b2
loc_5e37bb:
pop esi
add esp, 044h
ret
.text ends
end
