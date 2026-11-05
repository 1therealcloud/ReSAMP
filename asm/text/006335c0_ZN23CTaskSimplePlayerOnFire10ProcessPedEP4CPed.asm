.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN13CLocalisation10PedsOnFireEv:near
extern _ZN18CTaskComplexOnFire17ComputeFireDamageEP4CPedR18CPedDamageResponse:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CFire10ExtinguishEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern _eh_handler_6335c0:near
extern unk_b7cee6:byte
public _ZN23CTaskSimplePlayerOnFire10ProcessPedEP4CPed
public loc_6335f9
public loc_63361f
public loc_63363a
public loc_633661
public loc_6336c2
public loc_633744
public loc_633762
public loc_633778
public loc_633783
.text segment byte public use32 'CODE'
_ZN23CTaskSimplePlayerOnFire10ProcessPedEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6335c0
push eax
mov dword ptr fs:[0], esp
sub esp, 050h
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 010h]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
push edi
jne short loc_6335f9
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], 01388h
mov byte ptr [esi + 010h], 1
loc_6335f9:
mov edi, dword ptr [esp + 06Ch]
cmp dword ptr [edi + 0730h], ebx
je near ptr loc_633783
cmp byte ptr [esi + 010h], bl
je short loc_63363a
cmp byte ptr [esi + 011h], bl
je short loc_63361f
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 8], ecx
mov byte ptr [esi + 011h], bl
loc_63361f:
mov edx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, ecx
cmp eax, edx
sbb al, al
inc al
db 03Ah,0C3h ; cmp al, bl
jne near ptr loc_633778
loc_63363a:
mov ecx, dword ptr [edi + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
jne near ptr loc_633778
cmp dword ptr ds:[_ZN6CWorld7PlayersE], edi
jne short loc_633661
cmp byte ptr ds:[unk_b7cee6], bl
jne near ptr loc_633762
loc_633661:
lea eax, [esp + 0Ch]
push eax
push edi
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov byte ptr [esp + 01Ch], bl
mov byte ptr [esp + 01Dh], bl
mov byte ptr [esp + 01Eh], bl
mov byte ptr [esp + 01Fh], bl
call near ptr _ZN18CTaskComplexOnFire17ComputeFireDamageEP4CPedR18CPedDamageResponse
mov al, byte ptr [esp + 01Ch]
add esp, 8
db 03Ah,0C3h ; cmp al, bl
je near ptr loc_633744
cmp byte ptr [esi + 014h], bl
jne near ptr loc_633783
call near ptr _ZN13CLocalisation10PedsOnFireEv
test al, al
je short loc_6336c2
push ebx
push ebx
push ebx
push 03DCCCCCDh
push ebx
push 015Ah
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
loc_6336c2:
mov ecx, dword ptr [edi + 046Ch]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr ecx, 8
and ecx, 0FFFFFF01h
push ecx
push ebx
push ebx
push 3
push 025h
push edx
push ebx
lea ecx, [esp + 034h]
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov edi, dword ptr [edi + 047Ch]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 050h], eax
push ebx
lea eax, [esp + 01Ch]
mov dword ptr [esp + 058h], ecx
push eax
lea ecx, [edi + 068h]
mov dword ptr [esp + 06Ch], ebx
mov dword ptr [esp + 060h], edx
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 018h]
mov byte ptr [esi + 014h], 1
mov dword ptr [esp + 064h], 0FFFFFFFFh
call near ptr _ZN12CEventDamageD2Ev
pop edi
pop esi
xor al, al
pop ebx
mov ecx, dword ptr [esp + 050h]
mov dword ptr fs:[0], ecx
add esp, 05Ch
ret 4
loc_633744:
call near ptr _ZN13CLocalisation10PedsOnFireEv
test al, al
je short loc_633762
push ebx
push ebx
push ebx
push 03DCCCCCDh
push ebx
push 015Ah
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
loc_633762:
pop edi
pop esi
xor al, al
pop ebx
mov ecx, dword ptr [esp + 050h]
mov dword ptr fs:[0], ecx
add esp, 05Ch
ret 4
loc_633778:
mov ecx, dword ptr [edi + 0730h]
call near ptr _ZN5CFire10ExtinguishEv
loc_633783:
mov ecx, dword ptr [esp + 05Ch]
pop edi
pop esi
mov al, 1
pop ebx
mov dword ptr fs:[0], ecx
add esp, 05Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
