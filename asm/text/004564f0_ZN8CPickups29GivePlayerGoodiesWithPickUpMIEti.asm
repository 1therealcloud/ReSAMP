.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CPed__GetWantedLevel:near
extern MI_HORSESHOE:byte
extern MI_OYSTER:byte
extern MI_PICKUP_ADRENALINE:byte
extern MI_PICKUP_BODYARMOUR:byte
extern MI_PICKUP_BONUS:byte
extern MI_PICKUP_BRIBE:byte
extern MI_PICKUP_HEALTH:byte
extern MI_PICKUP_INFO:byte
extern MI_PICKUP_KILLFRENZY:byte
extern _Z13FindPlayerPedi:near
extern _ZN10CPlayerPed14SetWantedLevelEi:near
extern _ZN10CPlayerPed17ResetSprintEnergyEv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN18CTaskSimpleJetPackC2EPK7CVectorfiP7CEntity:near
extern _ZN19CEventScriptCommandC2EiP5CTaskb:near
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN5CTasknwEj:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats22UpdateStatsAddToHealthEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN8CPickups14PickedUpOysterEv:near
extern _ZN8CPickups17PickedUpHorseShoeEv:near
extern __ftol2:near
extern _eh_handler_4564f0:near
extern unk_b7cee7:byte
extern unk_b7cee8:byte
public _ZN8CPickups29GivePlayerGoodiesWithPickUpMIEti
public loc_456522
public loc_456535
public loc_45658d
public loc_4565d7
public loc_45664f
public loc_456679
public loc_45668b
public loc_4566af
public loc_4566d5
public loc_456717
public loc_456719
public loc_456783
public loc_4567a4
public loc_4567c5
.text segment byte public use32 'CODE'
_ZN8CPickups29GivePlayerGoodiesWithPickUpMIEti:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4564f0
push eax
mov eax, dword ptr [esp + 014h]
mov dword ptr fs:[0], esp
sub esp, 018h
test eax, eax
push esi
push edi
jle short loc_456522
mov ecx, eax
imul ecx, ecx, 0190h
mov esi, dword ptr [ecx + _ZN6CWorld7PlayersE]
jmp short loc_456535
loc_456522:
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
mov esi, dword ptr [edx + _ZN6CWorld7PlayersE]
loc_456535:
mov cx, word ptr [esp + 030h]
cmp cx, word ptr ds:[MI_PICKUP_ADRENALINE]
jne short loc_45658d
mov eax, dword ptr [esi + 0480h]
or dword ptr [eax + 034h], 2
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr [esi + 0480h]
add eax, 04E20h
mov dword ptr [ecx + 03Ch], eax
mov ecx, esi
call near ptr _ZN10CPlayerPed17ResetSprintEnergyEv
push 03F800000h
push 0
push 9
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
pop edi
mov al, 1
pop esi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret
loc_45658d:
cmp cx, word ptr ds:[MI_PICKUP_BODYARMOUR]
jne short loc_4565d7
imul eax, eax, 0190h
movzx edx, byte ptr [eax + unk_b7cee8]
push 03F800000h
mov dword ptr [esp + 034h], edx
push 0
fild dword ptr [esp + 038h]
push 0Ah
mov ecx, offset AudioEngine
fstp dword ptr [esi + 0548h]
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
pop edi
mov al, 1
pop esi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret
loc_4565d7:
cmp cx, word ptr ds:[MI_PICKUP_INFO]
je near ptr loc_4566af
cmp cx, word ptr ds:[MI_PICKUP_HEALTH]
jne short loc_45664f
imul eax, eax, 0190h
lea edi, [eax + unk_b7cee7]
movzx eax, byte ptr [edi]
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
fsub dword ptr [esi + 0540h]
call near ptr __ftol2
push eax
call near ptr _ZN6CStats22UpdateStatsAddToHealthEj
movzx ecx, byte ptr [edi]
add esp, 4
mov dword ptr [esp + 030h], ecx
push 03F800000h
fild dword ptr [esp + 034h]
push 0
push 8
mov ecx, offset AudioEngine
fstp dword ptr [esi + 0540h]
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
pop edi
mov al, 1
pop esi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret
loc_45664f:
cmp cx, word ptr ds:[MI_PICKUP_BONUS]
je short loc_4566af
cmp cx, word ptr ds:[MI_PICKUP_BRIBE]
jne short loc_4566d5
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr CPed__GetWantedLevel
dec eax
jns short loc_456679
xor eax, eax
jmp short loc_45668b
loc_456679:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr CPed__GetWantedLevel
dec eax
loc_45668b:
push eax
push 0
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed14SetWantedLevelEi
push 03F800000h
push 0B6h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_4566af:
push 03F800000h
push 0
push 0Bh
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
pop edi
mov al, 1
pop esi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret
loc_4566d5:
cmp cx, word ptr ds:[MI_PICKUP_KILLFRENZY]
je short loc_4566af
cmp cx, 0172h
jne near ptr loc_456783
push 070h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 0
je short loc_456717
push 0
push 0
push 041200000h
push 0
mov ecx, eax
call near ptr _ZN18CTaskSimpleJetPackC2EPK7CVectorfiP7CEntity
jmp short loc_456719
loc_456717:
xor eax, eax
loc_456719:
push 0
push eax
push 3
lea ecx, [esp + 014h]
mov dword ptr [esp + 034h], 0FFFFFFFFh
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
mov esi, dword ptr [esi + 047Ch]
push 0
lea edx, [esp + 0Ch]
push edx
lea ecx, [esi + 068h]
mov dword ptr [esp + 030h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
push 03F800000h
push 0
push 0Bh
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
lea ecx, [esp + 8]
mov dword ptr [esp + 028h], 0FFFFFFFFh
call near ptr _ZN19CEventScriptCommandD2Ev
pop edi
mov al, 1
pop esi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret
loc_456783:
cmp cx, word ptr ds:[MI_OYSTER]
jne short loc_4567a4
call near ptr _ZN8CPickups14PickedUpOysterEv
pop edi
mov al, 1
pop esi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret
loc_4567a4:
cmp cx, word ptr ds:[MI_HORSESHOE]
jne short loc_4567c5
call near ptr _ZN8CPickups17PickedUpHorseShoeEv
pop edi
mov al, 1
pop esi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret
loc_4567c5:
mov ecx, dword ptr [esp + 020h]
pop edi
xor al, al
pop esi
mov dword ptr fs:[0], ecx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
