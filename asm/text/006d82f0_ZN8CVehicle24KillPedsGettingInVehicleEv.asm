.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb:near
extern _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CEventDamage10AffectsPedEP4CPed:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _eh_handler_6d82f0:near
public _ZN8CVehicle24KillPedsGettingInVehicleEv
public loc_6d8330
public loc_6d839a
public loc_6d839d
public loc_6d8411
public loc_6d8416
public loc_6d8448
public loc_6d8450
public loc_6d845a
.text segment byte public use32 'CODE'
_ZN8CVehicle24KillPedsGettingInVehicleEv:
push -1
push offset _eh_handler_6d82f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 064h
push ebx
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push ebp
mov ebp, dword ptr [ecx + 8]
xor ebx, ebx
cmp ebp, ebx
mov dword ptr [esp + 0Ch], ecx
je near ptr loc_6d845a
mov eax, ebp
push esi
imul eax, eax, 07C4h
push edi
nop
loc_6d8330:
mov edx, dword ptr [ecx + 4]
dec ebp
sub eax, 07C4h
test byte ptr [edx + ebp*1], 080h
mov dword ptr [esp + 010h], eax
jne near ptr loc_6d8450
mov esi, dword ptr [ecx]
add esi, eax
je near ptr loc_6d8450
mov edx, dword ptr [esi + 046Ch]
test dh, 1
jne near ptr loc_6d8450
test byte ptr [esi + 01Ch], 1
jne near ptr loc_6d8450
mov eax, dword ptr [esi + 047Ch]
push 02BDh
lea ecx, [eax + 4]
xor edi, edi
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
cmp eax, ebx
jne short loc_6d839a
mov eax, dword ptr [esi + 047Ch]
push 02BCh
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
cmp eax, ebx
je short loc_6d839d
loc_6d839a:
mov edi, dword ptr [eax + 0Ch]
loc_6d839d:
cmp edi, dword ptr [esp + 018h]
jne near ptr loc_6d8448
push ebx
push 3
push 033h
push 0447A0000h
push esi
lea ecx, [esp + 030h]
call near ptr _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb
mov eax, dword ptr [esi + 046Ch]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr eax, 8
and eax, 0FFFFFF01h
push eax
push ebx
push ebx
push 3
push 033h
push ecx
push esi
lea ecx, [esp + 04Ch]
mov dword ptr [esp + 098h], ebx
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
push esi
lea ecx, [esp + 034h]
mov byte ptr [esp + 080h], 1
call near ptr _ZNK12CEventDamage10AffectsPedEP4CPed
test al, al
je short loc_6d8411
push 1
lea edx, [esp + 06Ch]
push edx
push esi
lea ecx, [esp + 028h]
call near ptr _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb
jmp short loc_6d8416
loc_6d8411:
mov byte ptr [esp + 072h], 1
loc_6d8416:
mov esi, dword ptr [esi + 047Ch]
push ebx
lea eax, [esp + 034h]
push eax
lea ecx, [esi + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 030h]
mov byte ptr [esp + 07Ch], bl
call near ptr _ZN12CEventDamageD2Ev
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 07Ch], 0FFFFFFFFh
call near ptr CPedDamageResponseCalculator__dtor
loc_6d8448:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
loc_6d8450:
cmp ebp, ebx
jne near ptr loc_6d8330
pop edi
pop esi
loc_6d845a:
mov ecx, dword ptr [esp + 06Ch]
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 070h
ret
db 090h,090h,090h,090h,090h
.text ends
end
