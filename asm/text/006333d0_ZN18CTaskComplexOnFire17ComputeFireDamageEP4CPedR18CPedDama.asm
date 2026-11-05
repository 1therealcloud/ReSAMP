.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb:near
extern _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _eh_handler_6333d0:near
extern unk_858cdc:byte
extern unk_86db40:byte
public _ZN18CTaskComplexOnFire17ComputeFireDamageEP4CPedR18CPedDamageResponse
public loc_633405
public loc_633460
.text segment byte public use32 'CODE'
_ZN18CTaskComplexOnFire17ComputeFireDamageEP4CPedR18CPedDamageResponse:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6333d0
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
push esi
mov esi, dword ptr [esp + 028h]
test dword ptr [esi + 040h], 080000h
jne short loc_633460
mov eax, dword ptr [esi + 0730h]
xor ecx, ecx
test eax, eax
je short loc_633405
mov ecx, dword ptr [eax + 014h]
loc_633405:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push 0
fmul dword ptr [esi + 0734h]
push 3
push 025h
fmul dword ptr ds:[unk_86db40]
fmul dword ptr ds:[unk_858cdc]
fstp dword ptr [esp + 034h]
mov eax, dword ptr [esp + 034h]
push eax
push ecx
lea ecx, [esp + 018h]
call near ptr _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb
mov ecx, dword ptr [esp + 02Ch]
push 0
push ecx
push esi
lea ecx, [esp + 010h]
mov dword ptr [esp + 02Ch], 0
call near ptr _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb
lea ecx, [esp + 4]
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr CPedDamageResponseCalculator__dtor
loc_633460:
mov ecx, dword ptr [esp + 018h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 020h
ret
.text ends
end
