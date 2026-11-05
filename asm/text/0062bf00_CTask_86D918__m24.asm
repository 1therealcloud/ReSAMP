.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN16CPedIntelligence20SetTaskDuckSecondaryEt:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN4CPed17ReleaseCoverPointEv:near
extern _ZN5CTasknwEj:near
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern _eh_handler_62bf00:near
extern _rand:near
extern fOne:byte
extern loc_600000:near
extern sub_621500:near
extern sub_626fc0:near
extern sub_6992b0:near
extern sub_699570:near
extern unk_858b44:byte
extern unk_858c84:byte
extern unk_858ca4:byte
public CTask_86D918__m24
public loc_62bf69
public loc_62bf75
public loc_62bf78
public loc_62c01d
public loc_62c033
public loc_62c036
public loc_62c05f
public loc_62c062
public loc_62c08c
public loc_62c08f
public loc_62c0f6
public loc_62c0f8
public loc_62c104
public loc_62c12c
public loc_62c142
public loc_62c14b
public loc_62c15f
public loc_62c167
public loc_62c16d
public loc_62c16f
public loc_62c174
.text segment byte public use32 'CODE'
CTask_86D918__m24:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_62bf00
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 02Ch]
push edi
mov edi, ecx
mov byte ptr [edi + 034h], 0
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov ebx, dword ptr [eax + esi*1 + 05A0h]
lea eax, [eax + esi*1 + 05A0h]
mov ecx, esi
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ebp, eax
mov eax, dword ptr [edi + 0Ch]
add esp, 8
test eax, eax
je near ptr loc_62c174
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_62bf69
lea edx, [esi + 4]
loc_62bf69:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_62bf75
add ecx, 030h
jmp short loc_62bf78
loc_62bf75:
lea ecx, [eax + 4]
loc_62bf78:
fld dword ptr [ecx + 8]
fsub dword ptr [edx + 8]
fld dword ptr [ecx + 4]
fsub dword ptr [edx + 4]
fld dword ptr [ecx]
movsx ecx, byte ptr [eax + 0718h]
fsub dword ptr [edx]
imul ecx, ecx, 01Ch
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
lea ecx, [ecx + eax*1 + 05A0h]
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 010h]
fstp st(3)
fstp st(0)
fstp st(0)
fsqrt
fstp dword ptr [esp + 030h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
mov bl, al
mov eax, dword ptr [esi + 046Ch]
neg bl
sbb bl, bl
inc bl
test eax, 0200000h
jne near ptr loc_62c104
call near ptr _rand
test al, 1
je near ptr loc_62c104
mov al, byte ptr [edi + 030h]
test al, al
jle near ptr loc_62c104
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[unk_858ca4]
fnstsw ax
test ah, 041h
je short loc_62c01d
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[unk_858b44]
fnstsw ax
test ah, 041h
jne near ptr loc_62c104
test bl, bl
je near ptr loc_62c104
loc_62c01d:
mov ecx, esi
call near ptr _ZN4CPed17ReleaseCoverPointEv
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_62c033
lea eax, [ecx + 030h]
jmp short loc_62c036
loc_62c033:
add eax, 4
loc_62c036:
push 0
push eax
push esi
call near ptr sub_6992b0
add esp, 0Ch
test eax, eax
mov dword ptr [esi + 0788h], eax
je near ptr loc_62c104
mov ecx, dword ptr [edi + 0Ch]
mov edx, dword ptr [ecx + 014h]
test edx, edx
je short loc_62c05f
lea ecx, [edx + 030h]
jmp short loc_62c062
loc_62c05f:
add ecx, 4
loc_62c062:
lea edx, [esp + 014h]
push edx
push ecx
push esi
push eax
call near ptr sub_699570
fld dword ptr [esp + 02Ch]
fadd dword ptr ds:[fOne]
mov eax, dword ptr [esi + 014h]
add esp, 010h
test eax, eax
fstp dword ptr [esp + 01Ch]
je short loc_62c08c
add eax, 030h
jmp short loc_62c08f
loc_62c08c:
lea eax, [esi + 4]
loc_62c08f:
push 0
push 0
push 0
push 0
push 0
push 1
push 1
push eax
lea eax, [esp + 034h]
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je near ptr loc_62c142
mov ecx, dword ptr [esi + 047Ch]
push 01770h
call near ptr _ZN16CPedIntelligence20SetTaskDuckSecondaryEt
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 0
je short loc_62c0f6
push 0
push 1
push 03F000000h
lea ecx, [esp + 020h]
push ecx
push 6
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
jmp short loc_62c0f8
loc_62c0f6:
xor eax, eax
loc_62c0f8:
test eax, eax
mov dword ptr [esp + 028h], 0FFFFFFFFh
jne short loc_62c174
loc_62c104:
fld dword ptr [ebp + 4]
fld st(0)
fmul st(0), st(1)
fmul dword ptr ds:[unk_858c84]
fld dword ptr [esp + 010h]
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
je short loc_62c12c
push esi
mov ecx, edi
call near ptr sub_621500
test al, al
jne short loc_62c15f
loc_62c12c:
test dword ptr [esi + 046Ch], offset loc_600000
mov ecx, edi
push esi
jne short loc_62c14b
push 038Bh
jmp short loc_62c16f
loc_62c142:
mov ecx, esi
call near ptr _ZN4CPed17ReleaseCoverPointEv
jmp short loc_62c104
loc_62c14b:
call near ptr sub_621500
test al, al
jne short loc_62c167
mov edx, dword ptr [ebp + 018h]
shr edx, 8
test dl, 1
jne short loc_62c167
loc_62c15f:
push esi
push 03FCh
jmp short loc_62c16d
loc_62c167:
push esi
push 0CAh
loc_62c16d:
mov ecx, edi
loc_62c16f:
call near ptr sub_626fc0
loc_62c174:
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
