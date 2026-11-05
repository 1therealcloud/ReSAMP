.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN17CTaskSimpleUseGun14ControlGunMoveEP9CVector2D:near
extern _ZN17CTaskSimpleUseGunC2EP7CEntity7CVectorash:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN5CTasknwEj:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern _eh_handler_6689e0:near
extern _rand:near
extern fMinusOne:byte
extern fOne:byte
extern sub_46fe60:near
extern sub_61e040:near
extern unk_86fc84:byte
extern unk_86fc88:byte
public CTaskComplexGoToPointAiming__m28
public loc_668a46
public loc_668a82
public loc_668afc
public loc_668b0e
public loc_668b31
public loc_668bb3
public loc_668bb5
public loc_668bd3
public loc_668c19
public loc_668c39
public loc_668c55
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAiming__m28:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_6689e0
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 028h]
movsx eax, byte ptr [edi + 0718h]
imul eax, eax, 01Ch
mov ebx, dword ptr [eax + edi*1 + 05A0h]
mov esi, ecx
mov ebp, dword ptr [esi + 8]
lea eax, [eax + edi*1 + 05A0h]
mov ecx, edi
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ebx, eax
mov al, byte ptr [esi + 034h]
add esp, 8
test al, 1
je short loc_668a46
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 024h]
mov ebp, eax
jmp near ptr loc_668c55
loc_668a46:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
sub eax, 0387h
je near ptr loc_668b31
sub eax, 075h
jne near ptr loc_668c55
mov ecx, dword ptr [edi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
je near ptr loc_668c55
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_668a82
lea ecx, [edi + 4]
loc_668a82:
fld dword ptr [esi + 020h]
fsub dword ptr [ecx]
fld dword ptr [esi + 024h]
fsub dword ptr [ecx + 4]
fld dword ptr [esi + 028h]
fsub dword ptr [ecx + 8]
fld st(0)
fmul dword ptr [eax + 8]
fld st(2)
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld st(3)
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fmul dword ptr [eax + 018h]
fxch st(1)
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fmul dword ptr ds:[fMinusOne]
fld st(0)
fmul st(0), st(1)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld dword ptr [esi + 02Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_668afc
fsqrt
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
jmp short loc_668b0e
loc_668afc:
fstp st(0)
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
loc_668b0e:
mov edi, dword ptr [edi + 047Ch]
fstp st(0)
lea ecx, [esp + 010h]
push ecx
push 0
lea ecx, [edi + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, eax
call near ptr _ZN17CTaskSimpleUseGun14ControlGunMoveEP9CVector2D
jmp near ptr loc_668c55
loc_668b31:
mov edx, dword ptr ds:[unk_86fc88]
mov eax, dword ptr ds:[unk_86fc84]
push 0
push edx
push eax
lea ecx, [esi + 020h]
push ecx
mov ecx, dword ptr [esi + 8]
call near ptr sub_46fe60
mov edx, dword ptr [ebx + 018h]
shr edx, 1
test dl, 1
je near ptr loc_668c55
mov eax, dword ptr [edi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
jne short loc_668bd3
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], 0
je short loc_668bb3
push 0
push 1
push 1
sub esp, 0Ch
lea ecx, [esi + 014h]
mov ebx, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], ebx
mov ebx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], ebx
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 010h]
push edx
mov ecx, eax
call near ptr _ZN17CTaskSimpleUseGunC2EP7CEntity7CVectorash
jmp short loc_668bb5
loc_668bb3:
xor eax, eax
loc_668bb5:
mov ecx, dword ptr [edi + 047Ch]
push 0
push eax
add ecx, 4
mov dword ptr [esp + 028h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
jmp near ptr loc_668c55
loc_668bd3:
mov ecx, dword ptr [edi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
je short loc_668c39
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 0385h
jne short loc_668c19
call near ptr _rand
test al, 03Fh
jne short loc_668c19
mov eax, dword ptr [edi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, dword ptr [esi + 010h]
push 2
push ecx
push edi
mov ecx, eax
call near ptr sub_61e040
jmp short loc_668c55
loc_668c19:
mov eax, dword ptr [edi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [esi + 010h]
push 1
push edx
push edi
mov ecx, eax
call near ptr sub_61e040
jmp short loc_668c55
loc_668c39:
mov eax, dword ptr [edi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
push 0
push 1
push edi
mov ecx, eax
call dword ptr [edx + 018h]
loc_668c55:
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
mov eax, ebp
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 014h
ret 4
db 090h,090h,090h,090h
.text ends
end
