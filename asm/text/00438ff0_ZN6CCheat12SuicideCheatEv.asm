.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern _Z13FindPlayerPedi:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb:near
extern _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CEventDamage10AffectsPedEP4CPed:near
extern _eh_handler_438ff0:near
public _ZN6CCheat12SuicideCheatEv
public loc_43907b
public loc_439080
.text segment byte public use32 'CODE'
_ZN6CCheat12SuicideCheatEv:
push -1
push offset _eh_handler_438ff0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 058h
push 0
push 3
push 0
push 0447A0000h
push 0
lea ecx, [esp + 014h]
call near ptr _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 0
push 0
push 0
push 3
push 0
push eax
push 0
lea ecx, [esp + 030h]
mov dword ptr [esp + 07Ch], 0
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
push -1
mov byte ptr [esp + 064h], 1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
lea ecx, [esp + 018h]
call near ptr _ZNK12CEventDamage10AffectsPedEP4CPed
test al, al
je short loc_43907b
push 1
lea ecx, [esp + 050h]
push ecx
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
lea ecx, [esp + 0Ch]
call near ptr _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb
jmp short loc_439080
loc_43907b:
mov byte ptr [esp + 056h], 1
loc_439080:
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 047Ch]
add esp, 4
push 0
lea edx, [esp + 018h]
push edx
lea ecx, [eax + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 014h]
mov byte ptr [esp + 060h], 0
call near ptr _ZN12CEventDamageD2Ev
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
mov dword ptr [esp + 060h], 0FFFFFFFFh
call near ptr CPedDamageResponseCalculator__dtor
mov ecx, dword ptr [esp + 058h]
mov dword ptr fs:[0], ecx
add esp, 064h
ret
db 090h,090h,090h
.text ends
end
