.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexJump@@QAE@I@Z:near
extern CTaskComplexEvasiveStep__ctor:near
extern CTaskComplexWalkRoundCarWhileWandering__ctor:near
extern CTaskSimpleShakeFist__ctor:near
extern CTask_86F294__constructor:near
extern CVector__Scale:near
extern CheckTaskGoToPOINT:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN10CPlayerPed14AnnoyPlayerPedEb:near
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN4CPed13GetWeaponSlotE11eWeaponType:near
extern _ZN5CTasknwEj:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_4bd6a0:near
extern aCompvehiclecol:byte
extern dotProduct:near
extern fZero:byte
extern g_ikChainMan:byte
extern sub_421050:near
extern sub_5f1b00:near
extern sub_602350:near
extern sub_653b40:near
extern unk_858c58:byte
extern unk_858cdc:byte
extern unk_85aad0:byte
extern unk_85aad4:byte
public sub_4bd6a0
public loc_4bd754
public loc_4bd7d5
public loc_4bd7d7
public loc_4bd7fd
public loc_4bd826
public loc_4bd82c
public loc_4bd85a
public loc_4bd85c
public loc_4bd884
public loc_4bd89c
public loc_4bd8ab
public loc_4bd92f
public loc_4bd955
public loc_4bd9a1
public loc_4bda80
public loc_4bdaa6
public loc_4bdaad
public loc_4bdad9
public loc_4bdb18
public loc_4bdb1a
public loc_4bdb1d
public loc_4bdb25
public loc_4bdb5c
public loc_4bdb5d
.text segment byte public use32 'CODE'
sub_4bd6a0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4bd6a0
push eax
mov dword ptr fs:[0], esp
sub esp, 01Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 034h]
push edi
mov edi, dword ptr [ebp + 014h]
test edi, edi
mov ebx, ecx
je near ptr loc_4bdb5d
mov eax, dword ptr [ebx]
mov edx, dword ptr [eax + 0470h]
and edx, 0F7FFFFFFh
mov dword ptr [eax + 0470h], edx
fld dword ptr [edi + 04Ch]
fld dword ptr [edi + 048h]
mov eax, dword ptr [ebp + 010h]
fld dword ptr [edi + 044h]
mov dword ptr [esp + 038h], eax
fld st(0)
mov ax, word ptr [ebp + 0Eh]
db 066h,03Dh,01h,00h ; cmp ax, 1
fmul st(0), st(1)
fld st(2)
push esi
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fsqrt
fstp dword ptr [esp + 010h]
jne short loc_4bd754
push 01Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 03Ch], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 034h], eax
je near ptr loc_4bdb1a
mov ecx, dword ptr [ebx]
push edi
push ecx
lea edx, [esp + 01Ch]
push edx
call near ptr sub_653b40
add esp, 0Ch
push eax
push edi
mov ecx, esi
call near ptr CTaskComplexEvasiveStep__ctor
jmp near ptr loc_4bdb1a
loc_4bd754:
fld dword ptr [esp + 010h]
mov ecx, dword ptr [ebx]
fcomp dword ptr ds:[unk_85aad0]
fnstsw ax
test ah, 041h
jne near ptr loc_4bd884
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4bd7d7
mov esi, dword ptr [ebx]
test byte ptr [esi + 046Ch], 1
je short loc_4bd7d7
mov eax, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 04DCh]
lea ecx, [ebp + 018h]
push ecx
add eax, 010h
push eax
push edx
lea eax, [esp + 02Ch]
push eax
call near ptr CVector__Scale
add esp, 0Ch
push eax
call near ptr dotProduct
fcom dword ptr ds:[fZero]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_4bd7d5
fmul dword ptr [esi + 08Ch]
fadd dword ptr [esp + 03Ch]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4bd826
mov dword ptr [esp + 03Ch], 0
loc_4bd7d5:
fstp st(0)
loc_4bd7d7:
mov ecx, dword ptr [ebx]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4bd82c
fld dword ptr [esp + 03Ch]
fcomp dword ptr ds:[unk_85aad4]
fnstsw ax
test ah, 041h
jne short loc_4bd7fd
mov ecx, dword ptr ds:[unk_85aad4]
mov dword ptr [esp + 03Ch], ecx
loc_4bd7fd:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
test eax, eax
mov dword ptr [esp + 034h], 1
je short loc_4bd85a
mov edx, dword ptr [esp + 03Ch]
push edx
push edi
mov ecx, eax
call near ptr CTask_86F294__constructor
jmp short loc_4bd85c
loc_4bd826:
fstp dword ptr [esp + 03Ch]
jmp short loc_4bd7d7
loc_4bd82c:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
test eax, eax
mov dword ptr [esp + 034h], 2
je short loc_4bd85a
mov ecx, dword ptr [ebp + 010h]
mov edx, ecx
push edx
mov dword ptr [esp + 040h], ecx
push edi
mov ecx, eax
call near ptr CTask_86F294__constructor
jmp short loc_4bd85c
loc_4bd85a:
xor eax, eax
loc_4bd85c:
mov dword ptr [ebx + 024h], eax
mov eax, dword ptr [ebx]
cmp dword ptr [eax + 0128h], edi
mov dword ptr [esp + 034h], 0FFFFFFFFh
je near ptr loc_4bdb25
or dword ptr [eax + 0470h], 08000000h
jmp near ptr loc_4bdb25
loc_4bd884:
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4bd89c
mov eax, dword ptr [ebx]
mov eax, dword ptr [eax + 047Ch]
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
jne short loc_4bd8ab
loc_4bd89c:
mov ecx, dword ptr [ebx]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_4bd9a1
loc_4bd8ab:
mov esi, dword ptr [esp + 044h]
test esi, esi
je near ptr loc_4bd9a1
push esi
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je near ptr loc_4bd9a1
mov ecx, dword ptr [ebx]
cmp edi, dword ptr [ecx + 0568h]
jne short loc_4bd92f
fld dword ptr [ecx + 0558h]
fsub dword ptr [ecx + 055Ch]
fabs
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp near ptr loc_4bdb25
push edi
push ecx
call near ptr sub_5f1b00
add esp, 8
test al, al
je near ptr loc_4bdb25
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 03Ch], eax
test eax, eax
mov dword ptr [esp + 034h], 3
je near ptr loc_4bdb18
push 0
mov ecx, eax
call near ptr ??0CTaskComplexJump@@QAE@I@Z
jmp near ptr loc_4bdb1a
loc_4bd92f:
add esi, 0Ch
mov dword ptr [esp + 044h], esi
movsx esi, byte ptr [ebp + 030h]
cmp esi, 1
je near ptr loc_4bdb5c
push ecx
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_4bd955
mov esi, 6
loc_4bd955:
mov ecx, dword ptr [ebx]
mov ecx, dword ptr [ecx + 047Ch]
call near ptr sub_602350
push 058h
mov byte ptr [esp + 040h], al
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 034h], 4
je near ptr loc_4bdb18
movsx edx, byte ptr [ebp + 031h]
mov ecx, dword ptr [esp + 03Ch]
push edx
mov edx, dword ptr [esp + 048h]
push ecx
push edi
push edx
push esi
mov ecx, eax
call near ptr CTaskComplexWalkRoundCarWhileWandering__ctor
jmp near ptr loc_4bdb1a
loc_4bd9a1:
mov ecx, dword ptr [ebx]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_4bdad9
mov esi, dword ptr [ebx]
mov eax, dword ptr [esi + 046Ch]
test ah, 2
jne near ptr loc_4bdad9
mov eax, dword ptr [esi + 0480h]
fld dword ptr [eax + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_4bdaad
mov eax, dword ptr [edi + 0460h]
test eax, eax
je near ptr loc_4bdaad
push 0
mov ecx, esi
call near ptr _ZN10CPlayerPed14AnnoyPlayerPedEb
mov eax, dword ptr [ebx]
push 0
push 3
push 01F4h
push 03E800000h
push 1
push 0
push -1
push 0514h
push edi
push eax
push offset aCompvehiclecol
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [ecx + esi*1 + 05A0h]
test eax, eax
je short loc_4bda80
push eax
mov ecx, esi
call near ptr _ZN4CPed13GetWeaponSlotE11eWeaponType
cmp eax, 2
je short loc_4bda80
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
mov eax, dword ptr [edx + esi*1 + 05A0h]
push eax
mov ecx, esi
call near ptr _ZN4CPed13GetWeaponSlotE11eWeaponType
cmp eax, 4
je short loc_4bda80
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov eax, dword ptr [eax + esi*1 + 05A0h]
push eax
mov ecx, esi
call near ptr _ZN4CPed13GetWeaponSlotE11eWeaponType
cmp eax, 1
jne near ptr loc_4bdb25
loc_4bda80:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 03Ch], eax
test eax, eax
mov dword ptr [esp + 034h], 5
je short loc_4bdaa6
mov ecx, eax
call near ptr CTaskSimpleShakeFist__ctor
mov dword ptr [ebx + 030h], eax
jmp short loc_4bdb1d
loc_4bdaa6:
xor eax, eax
mov dword ptr [ebx + 030h], eax
jmp short loc_4bdb1d
loc_4bdaad:
push 0
push 3
push 01F4h
push 03E800000h
push 1
push 0
push -1
push 0320h
push edi
push esi
push offset aCompvehiclecol
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
jmp short loc_4bdb25
loc_4bdad9:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858cdc]
fnstsw ax
test ah, 041h
jne short loc_4bdb25
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 044h], eax
test eax, eax
mov dword ptr [esp + 034h], 6
je short loc_4bdb18
mov ecx, dword ptr [ebp + 010h]
mov edx, ecx
push edx
mov dword ptr [esp + 040h], ecx
push edi
mov ecx, eax
call near ptr CTask_86F294__constructor
jmp short loc_4bdb1a
loc_4bdb18:
xor eax, eax
loc_4bdb1a:
mov dword ptr [ebx + 024h], eax
loc_4bdb1d:
mov dword ptr [esp + 034h], 0FFFFFFFFh
loc_4bdb25:
mov ecx, dword ptr [ebx + 024h]
test ecx, ecx
je short loc_4bdb5c
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 01F9h
jne short loc_4bdb5c
mov edi, dword ptr [edi + 0460h]
test edi, edi
je short loc_4bdb5c
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4bdb5c
mov ecx, dword ptr [ebx]
mov ecx, dword ptr [ecx + 047Ch]
push 2
call near ptr sub_421050
loc_4bdb5c:
pop esi
loc_4bdb5d:
mov ecx, dword ptr [esp + 028h]
pop edi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 028h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
