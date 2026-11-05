.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN23CTaskSimplePlayerOnFoot18PlayerControlZeldaEP10CPlayerPedb:near
extern _ZN23CTaskSimplePlayerOnFoot19PlayerControlDuckedEP10CPlayerPed:near
extern _ZN23CTaskSimplePlayerOnFoot19ProcessPlayerWeaponEP10CPlayerPed:near
extern _ZN23CTaskSimplePlayerOnFoot20PlayerControlFighterEP10CPlayerPed:near
extern _ZN23CTaskSimplePlayerOnFoot24PlayerControlZeldaWeaponEP10CPlayerPed:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern _ZNK16CPedIntelligence15GetTaskFightingEv:near
public _ZN23CTaskSimplePlayerOnFoot10ProcessPedEP4CPed
public loc_68886e
public loc_68888d
public loc_6888ae
public loc_6888f1
public loc_6888fb
public loc_688912
.text segment byte public use32 'CODE'
_ZN23CTaskSimplePlayerOnFoot10ProcessPedEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
mov ecx, esi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
test eax, eax
je near ptr loc_688912
mov edx, dword ptr [esi + 0534h]
movsx eax, byte ptr [esi + 0718h]
cmp edx, 4
setge byte ptr [esp + 0Ch]
imul eax, eax, 01Ch
cmp dword ptr [eax + esi*1 + 05A0h], 9
jne short loc_68886e
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence15GetTaskFightingEv
test eax, eax
je short loc_68886e
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence15GetTaskFightingEv
cmp byte ptr [eax + 025h], 4
jne short loc_68886e
mov byte ptr [esp + 0Ch], 1
loc_68886e:
push 1
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
test dword ptr [esi + 046Ch], 04000000h
je short loc_68888d
push esi
mov ecx, edi
call near ptr _ZN23CTaskSimplePlayerOnFoot19PlayerControlDuckedEP10CPlayerPed
jmp short loc_6888fb
loc_68888d:
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence15GetTaskFightingEv
test eax, eax
je short loc_6888ae
mov al, byte ptr [esp + 0Ch]
test al, al
jne short loc_6888ae
push esi
mov ecx, edi
call near ptr _ZN23CTaskSimplePlayerOnFoot20PlayerControlFighterEP10CPlayerPed
jmp short loc_6888fb
loc_6888ae:
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
je short loc_6888f1
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
mov ecx, dword ptr [eax + 030h]
test ecx, ecx
je short loc_6888f1
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
mov ecx, dword ptr [eax + 030h]
mov edx, dword ptr [ecx + 018h]
shr edx, 1
test dl, 1
jne short loc_6888f1
push esi
mov ecx, edi
call near ptr _ZN23CTaskSimplePlayerOnFoot24PlayerControlZeldaWeaponEP10CPlayerPed
jmp short loc_6888fb
loc_6888f1:
push 0
push esi
mov ecx, edi
call near ptr _ZN23CTaskSimplePlayerOnFoot18PlayerControlZeldaEP10CPlayerPedb
loc_6888fb:
push esi
mov ecx, edi
call near ptr _ZN23CTaskSimplePlayerOnFoot19ProcessPlayerWeaponEP10CPlayerPed
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov dword ptr [edi + 0Ch], eax
pop edi
xor al, al
pop esi
ret 4
loc_688912:
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov dword ptr [edi + 0Ch], ecx
pop edi
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
