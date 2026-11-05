.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z13FindPlayerPedi:near
extern _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh:near
extern _ZN10FxSystem_c11PlayAndKillEv:near
extern _ZN11FxManager_c14CreateFxSystemEP12FxSystemBP_cP5RwV3dP11RwMatrixTagh:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType:near
extern _ZN9CPhysical15AddToMovingListEv:near
extern _eh_handler_5a1340:near
extern _rand:near
extern fOne:byte
extern g_fxMan:byte
extern unk_858b8c:byte
extern unk_85a7d0:byte
public _ZN7CObject7ExplodeEv
public loc_5a136a
public loc_5a136d
public loc_5a143d
public loc_5a144f
public loc_5a148e
public loc_5a150b
public loc_5a150e
public loc_5a1556
public loc_5a156a
.text segment byte public use32 'CODE'
_ZN7CObject7ExplodeEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5a1340
push eax
mov dword ptr fs:[0], esp
sub esp, 088h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5a136a
add eax, 030h
jmp short loc_5a136d
loc_5a136a:
lea eax, [esi + 4]
loc_5a136d:
mov ecx, dword ptr [eax]
push 0
mov dword ptr [esp + 018h], ecx
mov edx, dword ptr [eax + 4]
push 0BF800000h
push 1
mov dword ptr [esp + 024h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], eax
fld dword ptr [esp + 028h]
fadd dword ptr ds:[unk_858b8c]
push 064h
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
fstp dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 038h]
mov dword ptr [eax + 4], edx
push 9
push -1
mov dword ptr [eax + 8], ecx
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
push esi
call near ptr _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh
mov al, byte ptr [esi + 0144h]
add esp, 028h
cmp al, 0CAh
je near ptr loc_5a144f
cmp al, 0C8h
je short loc_5a144f
test byte ptr [esi + 040h], 4
jne near ptr loc_5a148e
fld dword ptr [esi + 04Ch]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esi + 04Ch]
call near ptr _rand
and eax, 0FFh
sub eax, 080h
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_85a7d0]
fadd dword ptr [esi + 044h]
fstp dword ptr [esi + 044h]
call near ptr _rand
and eax, 0FFh
sub eax, 080h
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
mov eax, dword ptr [esi + 01Ch]
test al, 4
fmul dword ptr ds:[unk_85a7d0]
fadd dword ptr [esi + 048h]
fstp dword ptr [esi + 048h]
jne short loc_5a143d
test eax, 040000h
je short loc_5a148e
loc_5a143d:
mov edx, dword ptr [esi]
push 0
mov ecx, esi
call dword ptr [edx + 010h]
mov ecx, esi
call near ptr _ZN9CPhysical15AddToMovingListEv
jmp short loc_5a148e
loc_5a144f:
fld dword ptr [esp + 01Ch]
push 033h
fsub dword ptr ds:[fOne]
push esi
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 020h]
fstp dword ptr [esp + 028h]
push ecx
push 0461C4000h
mov ecx, esi
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 03F800000h
call near ptr _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType
loc_5a148e:
mov edx, dword ptr [esi + 0160h]
cmp byte ptr [edx + 020h], 2
jne near ptr loc_5a156a
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esp + 048h]
call near ptr _ZN7CMatrixC2ERKS_
mov eax, dword ptr [esi + 0160h]
mov ecx, dword ptr [eax + 024h]
add eax, 024h
mov dword ptr [esp + 02Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 030h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 048h]
mov dword ptr [esp + 038h], eax
push edx
lea eax, [esp + 040h]
push eax
mov dword ptr [esp + 0A0h], 0
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esi + 014h]
add esp, 0Ch
test eax, eax
je short loc_5a150b
add eax, 030h
jmp short loc_5a150e
loc_5a150b:
lea eax, [esi + 4]
loc_5a150e:
fld dword ptr [esp + 8]
mov edx, dword ptr [esi + 0160h]
fadd dword ptr [eax]
push 0
push 0
lea ecx, [esp + 010h]
fstp dword ptr [esp + 010h]
push ecx
fld dword ptr [esp + 018h]
mov ecx, offset g_fxMan
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr [edx + 030h]
push eax
call near ptr _ZN11FxManager_c14CreateFxSystemEP12FxSystemBP_cP5RwV3dP11RwMatrixTagh
test eax, eax
je short loc_5a1556
mov ecx, eax
call near ptr _ZN10FxSystem_c11PlayAndKillEv
loc_5a1556:
lea ecx, [esp + 044h]
mov dword ptr [esp + 094h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_5a156a:
mov ecx, dword ptr [esp + 08Ch]
mov dword ptr fs:[0], ecx
pop esi
add esp, 094h
ret
.text ends
end
