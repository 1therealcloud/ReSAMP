.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CVector__Magnitude:near
extern CVehicle__GetRandomPassenger:near
extern TheCamera:byte
extern TheText:byte
extern _CPool_CStuntJump__atIndex:near
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN17CStuntJumpManager11m_iNumJumpsE:byte
extern _ZN17CStuntJumpManager11m_jumpStateE:byte
extern _ZN17CStuntJumpManager12m_bHitRewardE:byte
extern _ZN17CStuntJumpManager15m_iNumCompletedE:byte
extern _ZN17CStuntJumpManager17mp_poolStuntJumpsE:byte
extern _ZN17CStuntJumpManager8m_iTimerE:byte
extern _ZN17CStuntJumpManager9m_bActiveE:byte
extern _ZN17CStuntJumpManager9mp_ActiveE:byte
extern _ZN4CHud14SetHelpMessageEPcbbb:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer13ms_fTimeScaleE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CCamera11TakeControlEP7CEntityssi:near
extern _ZN7CCamera18RestoreWithJumpCutEv:near
extern _ZN7CCamera26SetCamPositionForFixedModeERK7CVectorS2_:near
extern _ZN7CReplay4ModeE:byte
extern _ZN9CBoundBox13IsPointWithinERK7CVector:near
extern _ZN9CMessages14AddBigMessageQEPtjt:near
extern _ZN9CMessages23AddBigMessageWithNumberEPtjtiiiiii:near
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern __ftol2:near
extern aReward:byte
extern aUsj:byte
extern aUsj_all:byte
extern g_blendDist_:byte
extern unk_858b38:byte
extern unk_858b40:byte
extern unk_858c4c:byte
public _ZN17CStuntJumpManager6UpdateEv
public loc_49c58c
public loc_49c595
public loc_49c5d8
public loc_49c605
public loc_49c633
public loc_49c647
public loc_49c65f
public loc_49c674
public loc_49c680
public loc_49c691
public loc_49c6aa
public loc_49c6ac
public loc_49c6b8
public loc_49c6bb
public loc_49c6cf
public loc_49c6d3
public loc_49c6e1
public loc_49c6e7
public loc_49c76d
public loc_49c810
public loc_49c833
public loc_49c836
public loc_49c87e
public loc_49c8d0
public loc_49c8dd
public loc_49c8e0
.text segment byte public use32 'CODE'
_ZN17CStuntJumpManager6UpdateEv:
mov eax, dword ptr ds:[_ZN17CStuntJumpManager17mp_poolStuntJumpsE]
sub esp, 0Ch
push ebx
xor ebx, ebx
cmp eax, ebx
je near ptr loc_49c8e0
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je near ptr loc_49c8e0
push ebp
push esi
push edi
push -1
call near ptr _Z13FindPlayerPedi
movzx esi, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul esi, esi, 0190h
mov ebp, eax
mov eax, dword ptr ds:[_ZN17CStuntJumpManager11m_jumpStateE]
mov edi, dword ptr [ebp + 058Ch]
add esp, 4
add esi, offset _ZN6CWorld7PlayersE
sub eax, ebx
je near ptr loc_49c76d
dec eax
je near ptr loc_49c647
dec eax
jne near ptr loc_49c8dd
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr ds:[_ZN17CStuntJumpManager8m_iTimerE]
add ecx, eax
cmp ecx, 012Ch
mov dword ptr ds:[_ZN17CStuntJumpManager8m_iTimerE], ecx
jl near ptr loc_49c8dd
mov ecx, offset TheCamera
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], 03F800000h
call near ptr _ZN7CCamera18RestoreWithJumpCutEv
mov al, byte ptr ds:[_ZN17CStuntJumpManager12m_bHitRewardE]
test al, al
je near ptr loc_49c633
mov eax, dword ptr ds:[_ZN17CStuntJumpManager9mp_ActiveE]
mov cl, byte ptr [eax + 040h]
test cl, cl
jne near ptr loc_49c633
mov byte ptr [eax + 040h], 1
mov eax, dword ptr ds:[_ZN17CStuntJumpManager15m_iNumCompletedE]
inc eax
push 03F800000h
push 091h
mov dword ptr ds:[_ZN17CStuntJumpManager15m_iNumCompletedE], eax
call near ptr _ZN6CStats13IncrementStatEtf
mov eax, dword ptr ds:[_ZN17CStuntJumpManager15m_iNumCompletedE]
mov ecx, dword ptr ds:[_ZN17CStuntJumpManager11m_iNumJumpsE]
add esp, 8
cmp eax, ecx
jne short loc_49c58c
mov edi, 02710h
jmp short loc_49c595
loc_49c58c:
mov ecx, dword ptr ds:[_ZN17CStuntJumpManager9mp_ActiveE]
mov edi, dword ptr [ecx + 03Ch]
loc_49c595:
mov ecx, dword ptr [esi + 0B8h]
push 03F800000h
add ecx, edi
push ebx
mov dword ptr [esi + 0B8h], ecx
push 02Bh
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
push offset aUsj
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
cmp eax, ebx
je short loc_49c5d8
push 4
push 01388h
push eax
call near ptr _ZN9CMessages14AddBigMessageQEPtjt
add esp, 0Ch
loc_49c5d8:
mov edx, dword ptr ds:[_ZN17CStuntJumpManager15m_iNumCompletedE]
cmp edx, dword ptr ds:[_ZN17CStuntJumpManager11m_iNumJumpsE]
jne short loc_49c605
push offset aUsj_all
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
cmp eax, ebx
je short loc_49c605
push ebx
push ebx
push ebx
push eax
call near ptr _ZN4CHud14SetHelpMessageEPcbbb
add esp, 010h
loc_49c605:
push offset aReward
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
cmp eax, ebx
je short loc_49c633
push -1
push -1
push -1
push -1
push -1
push edi
push 5
push 01770h
push eax
call near ptr _ZN9CMessages23AddBigMessageWithNumberEPtjtiiiiii
add esp, 024h
loc_49c633:
pop edi
pop esi
pop ebp
mov dword ptr ds:[_ZN17CStuntJumpManager11m_jumpStateE], ebx
mov dword ptr ds:[_ZN17CStuntJumpManager9mp_ActiveE], ebx
pop ebx
add esp, 0Ch
ret
loc_49c647:
mov ecx, dword ptr ds:[_ZN17CStuntJumpManager9mp_ActiveE]
cmp ecx, ebx
jne short loc_49c65f
pop edi
pop esi
pop ebp
mov dword ptr ds:[_ZN17CStuntJumpManager11m_jumpStateE], ebx
pop ebx
add esp, 0Ch
ret
loc_49c65f:
mov al, byte ptr [edi + 0B9h]
xor bl, bl
test al, al
je short loc_49c674
cmp dword ptr ds:[_ZN17CStuntJumpManager8m_iTimerE], 064h
jge short loc_49c6d3
loc_49c674:
mov al, byte ptr [esi + 0DCh]
test al, al
je short loc_49c680
mov bl, 1
loc_49c680:
mov edx, dword ptr [ebp + 046Ch]
mov eax, 0100h
db 085h,0D0h ; test eax, edx
jne short loc_49c691
mov bl, 1
loc_49c691:
mov dl, byte ptr [edi + 036h]
and dl, 0F8h
cmp dl, 028h
je short loc_49c6aa
test byte ptr [edi + 042Bh], 040h
jne short loc_49c6aa
test dword ptr [edi + 040h], eax
je short loc_49c6ac
loc_49c6aa:
mov bl, 1
loc_49c6ac:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_49c6b8
add eax, 030h
jmp short loc_49c6bb
loc_49c6b8:
lea eax, [edi + 4]
loc_49c6bb:
push eax
add ecx, 018h
call near ptr _ZN9CBoundBox13IsPointWithinERK7CVector
test al, al
je short loc_49c6cf
mov byte ptr ds:[_ZN17CStuntJumpManager12m_bHitRewardE], 1
loc_49c6cf:
test bl, bl
je short loc_49c6e1
loc_49c6d3:
mov dword ptr ds:[_ZN17CStuntJumpManager11m_jumpStateE], 2
xor edi, edi
jmp short loc_49c6e7
loc_49c6e1:
mov edi, dword ptr ds:[_ZN17CStuntJumpManager8m_iTimerE]
loc_49c6e7:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov esi, edi
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add edi, eax
cmp edi, 03E8h
mov dword ptr ds:[_ZN17CStuntJumpManager8m_iTimerE], edi
jle near ptr loc_49c8dd
cmp esi, 03E8h
jg near ptr loc_49c8dd
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_49c8dd
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov ecx, eax
call near ptr CVehicle__GetRandomPassenger
test eax, eax
je near ptr loc_49c8dd
push 0
push 0
push 0
push 03F800000h
push 0
push 025h
mov ecx, eax
call near ptr _ZN4CPed3SayEtjfhhh
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_49c76d:
mov al, byte ptr ds:[_ZN17CStuntJumpManager9m_bActiveE]
test al, al
je near ptr loc_49c8dd
mov al, byte ptr [esi + 0DCh]
test al, al
jne near ptr loc_49c8dd
mov eax, dword ptr [ebp + 046Ch]
test ah, 1
je near ptr loc_49c8dd
cmp edi, ebx
je near ptr loc_49c8dd
mov ecx, edi
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 4
je near ptr loc_49c8dd
cmp dword ptr [edi + 0460h], ebp
jne near ptr loc_49c8dd
mov ecx, edi
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 5
je near ptr loc_49c8dd
mov ecx, edi
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 3
je near ptr loc_49c8dd
mov al, byte ptr [edi + 0B9h]
test al, al
jne near ptr loc_49c8dd
lea ecx, [edi + 044h]
call near ptr CVector__Magnitude
fmul dword ptr ds:[unk_858b40]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 5
jnp near ptr loc_49c8dd
mov esi, dword ptr ds:[_ZN17CStuntJumpManager17mp_poolStuntJumpsE]
xor ebp, ebp
loc_49c810:
mov eax, dword ptr [esi + 4]
cmp byte ptr [eax + ebp*1], 0
js near ptr loc_49c8d0
push ebp
mov ecx, esi
call near ptr _CPool_CStuntJump__atIndex
mov ecx, eax
mov eax, dword ptr [edi + 014h]
cmp eax, ebx
je short loc_49c833
add eax, 030h
jmp short loc_49c836
loc_49c833:
lea eax, [edi + 4]
loc_49c836:
push eax
call near ptr _ZN9CBoundBox13IsPointWithinERK7CVector
test al, al
je near ptr loc_49c8d0
mov dword ptr ds:[_ZN17CStuntJumpManager11m_jumpStateE], 1
mov dword ptr ds:[_ZN17CStuntJumpManager9mp_ActiveE], ecx
mov dword ptr ds:[_ZN17CStuntJumpManager8m_iTimerE], ebx
mov byte ptr ds:[_ZN17CStuntJumpManager12m_bHitRewardE], 0
mov al, byte ptr [ecx + 041h]
test al, al
jne short loc_49c87e
push 03F800000h
push 090h
mov byte ptr [ecx + 041h], 1
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_49c87e:
mov edx, dword ptr ds:[_ZN17CStuntJumpManager9mp_ActiveE]
lea ecx, [esp + 010h]
push ecx
add edx, 030h
push edx
mov ecx, offset TheCamera
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], 03E99999Ah
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
call near ptr _ZN7CCamera26SetCamPositionForFixedModeERK7CVectorS2_
push 1
push 2
push 0Fh
push edi
mov ecx, offset TheCamera
call near ptr _ZN7CCamera11TakeControlEP7CEntityssi
mov esi, dword ptr ds:[_ZN17CStuntJumpManager17mp_poolStuntJumpsE]
loc_49c8d0:
inc ebp
cmp ebp, 0100h
jl near ptr loc_49c810
loc_49c8dd:
pop edi
pop esi
pop ebp
loc_49c8e0:
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
