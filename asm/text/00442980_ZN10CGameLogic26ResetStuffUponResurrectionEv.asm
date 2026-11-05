.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN10CGameLogic15TimeOfLastEventE:byte
extern _ZN10CGameLogic25SortOutStreamingAndMemoryERK7CVectorf:near
extern _ZN10CGameLogic36RestorePlayerStuffDuringResurrectionEP10CPlayerPed7CVectorf:near
extern _ZN10CGameLogic8PassTimeEj:near
extern _ZN10CGameLogic9GameStateE:byte
extern _ZN11CPlayerInfo6GetPosEv:near
extern _ZN11CPopulation24m_CountDownToPedsAtStartE:byte
extern _ZN11CReferences24RemoveReferencesToPlayerEv:near
extern _ZN4CPad11StopShakingEs:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPed12ClearWeaponsEv:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld26ClearExcitingStuffFromAreaERK7CVectorfh:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CCamera13SetMotionBlurEiiiii:near
extern _ZN8CCarCtrl22CountDownToCarsAtStartE:byte
extern _ZN8CCarCtrl27ClearInterestingVehicleListEv:near
extern _ZN9CMessages13ClearMessagesEh:near
extern _radToDeg:byte
extern unk_b6f154:byte
public _ZN10CGameLogic26ResetStuffUponResurrectionEv
public loc_4429db
public loc_4429de
public loc_442a25
public loc_442a2c
public loc_442a38
public loc_442a3b
.text segment byte public use32 'CODE'
_ZN10CGameLogic26ResetStuffUponResurrectionEv:
sub esp, 010h
push esi
movzx esi, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul esi, esi, 0190h
push edi
push 0
add esi, offset _ZN6CWorld7PlayersE
call near ptr _ZN9CMessages13ClearMessagesEh
add esp, 4
call near ptr _ZN8CCarCtrl27ClearInterestingVehicleListEv
push 1
push 0457A0000h
lea eax, [esp + 014h]
push eax
mov ecx, esi
call near ptr _ZN11CPlayerInfo6GetPosEv
push eax
call near ptr _ZN6CWorld26ClearExcitingStuffFromAreaERK7CVectorfh
push 02D0h
call near ptr _ZN10CGameLogic8PassTimeEj
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 014h]
add esp, 010h
test eax, eax
je short loc_4429db
add eax, 030h
jmp short loc_4429de
loc_4429db:
lea eax, [ecx + 4]
loc_4429de:
fld dword ptr [ecx + 0558h]
mov edi, dword ptr [eax]
fmul dword ptr ds:[_radToDeg]
sub esp, 010h
mov edx, esp
fstp dword ptr [esp + 0Ch]
mov dword ptr [edx], edi
mov edi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], edi
push ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN10CGameLogic36RestorePlayerStuffDuringResurrectionEP10CPlayerPed7CVectorf
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 014h]
add esp, 014h
test ecx, ecx
je short loc_442a25
fld dword ptr [ecx + 010h]
fchs
fld dword ptr [ecx + 014h]
fpatan
fstp dword ptr [esp + 8]
jmp short loc_442a2c
loc_442a25:
mov ecx, dword ptr [eax + 010h]
mov dword ptr [esp + 8], ecx
loc_442a2c:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_442a38
lea eax, [ecx + 030h]
jmp short loc_442a3b
loc_442a38:
add eax, 4
loc_442a3b:
mov edx, dword ptr [esp + 8]
push edx
push eax
call near ptr _ZN10CGameLogic25SortOutStreamingAndMemoryERK7CVectorf
add esp, 8
push 0
push 0
push 0
push 0
push 0
mov ecx, offset TheCamera
mov dword ptr ds:[unk_b6f154], 0
call near ptr _ZN7CCamera13SetMotionBlurEiiiii
push 0
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad11StopShakingEs
call near ptr _ZN11CReferences24RemoveReferencesToPlayerEv
mov al, 0Ah
mov byte ptr ds:[_ZN8CCarCtrl22CountDownToCarsAtStartE], al
mov byte ptr ds:[_ZN11CPopulation24m_CountDownToPedsAtStartE], al
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push eax
call near ptr _ZN4CPad6GetPadEi
mov word ptr [eax + 010Eh], 0
mov ecx, dword ptr [esi]
add esp, 4
call near ptr _ZN4CPed12ClearWeaponsEv
pop edi
mov byte ptr ds:[_ZN10CGameLogic9GameStateE], 0
mov dword ptr ds:[_ZN10CGameLogic15TimeOfLastEventE], 0
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
