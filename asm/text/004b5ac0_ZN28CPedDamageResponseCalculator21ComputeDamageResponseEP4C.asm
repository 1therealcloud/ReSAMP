.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CPlayerPed14AnnoyPlayerPedEb:near
extern _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN28CPedDamageResponseCalculator18ComputeWillKillPedEP4CPedR18CPedDamageResponseb:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_4b5ac0:near
extern fZero:byte
extern sub_4ad430:near
extern sub_4ad550:near
extern sub_60a110:near
extern unk_858b3c:byte
extern unk_b7ce7c:byte
extern unk_b7ced8:byte
extern unk_c09928:byte
public _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb
public loc_4b5b55
public loc_4b5b88
public loc_4b5b89
public loc_4b5baa
public loc_4b5c13
public loc_4b5c47
public loc_4b5c4e
public loc_4b5c75
public loc_4b5cdb
public loc_4b5cdc
.text segment byte public use32 'CODE'
_ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b5ac0
push eax
mov dword ptr fs:[0], esp
sub esp, 044h
push ebp
mov ebp, dword ptr [esp + 05Ch]
mov al, byte ptr [ebp + 0Ah]
test al, al
push esi
mov esi, ecx
jne near ptr loc_4b5cdc
push edi
mov edi, dword ptr [esp + 060h]
push ebp
push edi
mov dword ptr [ebp], 0
mov dword ptr [ebp + 4], 0
mov byte ptr [ebp + 8], 0
mov byte ptr [ebp + 9], 0
mov byte ptr [ebp + 0Ah], 1
mov byte ptr [ebp + 0Bh], 1
call near ptr sub_4ad430
push ebp
push edi
mov ecx, esi
call near ptr sub_4ad550
mov eax, dword ptr [esp + 068h]
push eax
push ebp
push edi
mov ecx, esi
call near ptr _ZN28CPedDamageResponseCalculator18ComputeWillKillPedEP4CPedR18CPedDamageResponseb
mov eax, dword ptr [esi]
test eax, eax
je short loc_4b5b89
push ebx
push -1
mov ebx, eax
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp ebx, eax
je short loc_4b5b55
mov ebx, dword ptr [esi]
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp ebx, eax
jne short loc_4b5b88
loc_4b5b55:
cmp ebx, edi
je short loc_4b5b88
fld dword ptr [ebp]
fadd dword ptr [ebp + 4]
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 041h
jne short loc_4b5b88
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + unk_b7ced8]
lea eax, [eax + unk_b7ced8]
inc ecx
mov dword ptr [eax], ecx
loc_4b5b88:
pop ebx
loc_4b5b89:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
jne short loc_4b5baa
push 0
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed14AnnoyPlayerPedEb
loc_4b5baa:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4b5c13
mov eax, dword ptr [esi]
test eax, eax
je short loc_4b5c13
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 3
jne short loc_4b5c13
mov edx, dword ptr [edi + 046Ch]
mov ecx, dword ptr [esi + 8]
shr edx, 8
and edx, 0FFFFFF01h
push edx
mov edx, dword ptr [esi + 0Ch]
push 0
push 0
push ecx
push edx
push 0
push eax
lea ecx, [esp + 028h]
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
lea eax, [esp + 0Ch]
push eax
mov ecx, edi
mov dword ptr [esp + 05Ch], 0
call near ptr sub_60a110
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 058h], 0FFFFFFFFh
call near ptr _ZN12CEventDamageD2Ev
loc_4b5c13:
fld dword ptr [ebp]
fadd dword ptr [ebp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_4b5cdb
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4b5c4e
mov eax, dword ptr [esi + 0Ch]
cmp eax, 4
je short loc_4b5c47
cmp eax, 8
je short loc_4b5c47
cmp eax, 9
jne short loc_4b5c4e
loc_4b5c47:
mov byte ptr [edi + 072Fh], 0C8h
loc_4b5c4e:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
jne short loc_4b5c75
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
imul ecx, ecx, 0190h
mov dword ptr [ecx + unk_b7ce7c], edx
loc_4b5c75:
mov al, byte ptr [esi + 0Ch]
mov byte ptr [edi + 0760h], al
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4b5cdb
lea eax, [edi + 0764h]
push eax
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [edi + 0768h], ecx
mov esi, dword ptr [esi]
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 3
jne short loc_4b5cdb
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4b5cdb
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add esp, 4
push edi
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
loc_4b5cdb:
pop edi
loc_4b5cdc:
mov ecx, dword ptr [esp + 04Ch]
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 050h
ret 0Ch
db 090h
.text ends
end
