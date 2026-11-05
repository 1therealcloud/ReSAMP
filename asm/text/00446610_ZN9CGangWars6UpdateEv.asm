.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Sub:near
extern GW_WasOnMission:byte
extern TheText:byte
extern _Z15FindPlayerCoorsi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN10CStreaming22StreamZoneModels_GangsERK7CVector:near
extern _ZN11CTheScripts18IsPlayerOnAMissionEv:near
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN5CText3GetEPKc:near
extern _ZN6CRadar17ChangeBlipDisplayEi12eBlipDisplay:near
extern _ZN6CRadar9ClearBlipEi:near
extern _ZN6CStats13DecrementStatEtf:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern _ZN8CWeather13WeatherRegionE:byte
extern _ZN9CGangWars10EndGangWarEb:near
extern _ZN9CGangWars10FightTimerE:byte
extern _ZN9CGangWars11ProvocationE:byte
extern _ZN9CGangWars11TimeStartedE:byte
extern _ZN9CGangWars11WarFerocityE:byte
extern _ZN9CGangWars13PointOfAttackE:byte
extern _ZN9CGangWars14LastTimeInAreaE:byte
extern _ZN9CGangWars15bGangWarsActiveE:byte
extern _ZN9CGangWars16CreateAttackWaveEii:near
extern _ZN9CGangWars16NumSpecificZonesE:byte
extern _ZN9CGangWars16bPlayerIsClosebyE:byte
extern _ZN9CGangWars16bTrainingMissionE:byte
extern _ZN9CGangWars16pZoneToFightOverE:byte
extern _ZN9CGangWars18AttackWaveOvercomeEv:near
extern _ZN9CGangWars18TimeTillNextAttackE:byte
extern _ZN9CGangWars20CreateDefendingGroupEi:near
extern _ZN9CGangWars21StartDefensiveGangWarEv:near
extern _ZN9CGangWars21StartOffensiveGangWarEv:near
extern _ZN9CGangWars23ReleaseCarsInAttackWaveEv:near
extern _ZN9CGangWars23ReleasePedsInAttackWaveEbb:near
extern _ZN9CGangWars27CalculateTimeTillNextAttackEv:near
extern _ZN9CGangWars27DoStuffWhenPlayerVictoriousEv:near
extern _ZN9CGangWars28MakeEnemyGainInfluenceInZoneEii:near
extern _ZN9CGangWars29MakePlayerGainInfluenceInZoneEf:near
extern _ZN9CGangWars31StrengthenPlayerInfluenceInZoneEi:near
extern _ZN9CGangWars37UpdateTerritoryUnderControlPercentageEv:near
extern _ZN9CGangWars5Gang1E:byte
extern _ZN9CGangWars5StateE:byte
extern _ZN9CGangWars6State2E:byte
extern _ZN9CGangWars9RadarBlipE:byte
extern _ZN9CMessages10AddMessageEPKcPtjtb:near
extern _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_:near
extern _ZN9CTheZones24FillZonesWithGangColoursEb:near
extern __ftol2:near
extern aGw_clr1:byte
extern aGw_clr2:byte
extern aGw_flee:byte
extern aGw_nosh:byte
extern aGw_slow:byte
extern aGw_warn:byte
extern aGw_won:byte
extern fTrainPlaneLODDistance:byte
extern fVehicleLODDistance:byte
extern fZero:byte
extern unk_858b38:byte
extern unk_858b40:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_858f4c:byte
extern unk_859928:byte
extern unk_859934:byte
extern unk_859948:byte
extern unk_859974:byte
extern unk_859978:byte
extern unk_96abcc:byte
public _ZN9CGangWars6UpdateEv
public loc_446639
public loc_446662
public loc_4466aa
public loc_4466b0
public loc_4466c5
public loc_4466e6
public loc_446739
public loc_4467c8
public loc_44681f
public loc_4468a9
public loc_4468f5
public loc_44690b
public loc_446910
public loc_44691c
public loc_4469e6
public loc_4469e8
public loc_4469f4
public loc_446a03
public loc_446a55
public loc_446a72
public loc_446aaa
public loc_446ab2
public loc_446ada
public loc_446af7
public loc_446b3c
public loc_446ba2
public loc_446be2
public loc_446c5c
public loc_446cca
public loc_446d60
public loc_446d7a
public loc_446dd2
public loc_446e0f
public loc_446e21
public loc_446e27
public loc_446e33
public loc_446e4b
public loc_446e7d
public loc_446e8c
public loc_446e99
public loc_446eb2
public loc_446ebf
public loc_446ece
public loc_446f3c
public loc_446f42
public loc_446f48
.text segment byte public use32 'CODE'
_ZN9CGangWars6UpdateEv:
sub esp, 034h
push ebx
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
xor ebx, ebx
test al, al
je short loc_446639
cmp byte ptr ds:[GW_WasOnMission], bl
jne short loc_446639
cmp dword ptr ds:[_ZN9CGangWars16NumSpecificZonesE], ebx
jne short loc_446639
push 1
call near ptr _ZN9CGangWars10EndGangWarEb
add esp, 4
loc_446639:
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
setne al
mov byte ptr ds:[GW_WasOnMission], al
cmp byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE], bl
db 0Fh,085h,0EEh,08h,00h,00h ; jne 0x446f42
cmp byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 038h
jne short loc_446662
call near ptr _ZN9CGangWars37UpdateTerritoryUnderControlPercentageEv
loc_446662:
cmp byte ptr ds:[_ZN9CGangWars15bGangWarsActiveE], bl
db 0Fh,084h,0D4h,08h,00h,00h ; je 0x446f42
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
db 0Fh,085h,0C7h,08h,00h,00h ; jne 0x446f42
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_859978]
fsubr dword ptr ds:[_ZN9CGangWars11ProvocationE]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4466aa
fstp st(0)
mov dword ptr ds:[_ZN9CGangWars11ProvocationE], 0
jmp short loc_4466b0
loc_4466aa:
fstp dword ptr ds:[_ZN9CGangWars11ProvocationE]
loc_4466b0:
mov eax, dword ptr ds:[_ZN9CGangWars5StateE]
cmp eax, 6
db 0Fh,087h,052h,02h,00h,00h ; ja 0x446910
db 0FFh,024h,085h,048h,06Fh,044h,00h ; jmp dword ptr [eax*4 + 0x446f48]
loc_4466c5:
fld dword ptr ds:[_ZN9CGangWars11ProvocationE]
fcomp dword ptr ds:[unk_859974]
fnstsw ax
test ah, 041h
jne near ptr loc_446910
call near ptr _ZN9CGangWars21StartOffensiveGangWarEv
jmp near ptr loc_446910
loc_4466e6:
mov ecx, dword ptr ds:[_ZN9CGangWars11TimeStartedE]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 02710h
cmp eax, ecx
jbe near ptr loc_446910
mov eax, dword ptr ds:[_ZN9CGangWars11WarFerocityE]
xor edx, edx
cmp eax, ebx
setl dl
push ebx
dec edx
and edx, eax
push edx
call near ptr _ZN9CGangWars16CreateAttackWaveEii
add esp, 8
test al, al
je near ptr loc_446910
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[_ZN9CGangWars5StateE], 2
mov dword ptr ds:[_ZN9CGangWars11TimeStartedE], eax
jmp near ptr loc_44691c
loc_446739:
call near ptr _ZN9CGangWars18AttackWaveOvercomeEv
test al, al
je near ptr loc_446910
push ebx
push ebx
call near ptr _ZN9CGangWars23ReleasePedsInAttackWaveEbb
call near ptr _ZN9CGangWars23ReleaseCarsInAttackWaveEv
push 03E99999Ah
call near ptr _ZN9CGangWars29MakePlayerGainInfluenceInZoneEf
add esp, 0Ch
test al, al
jne near ptr loc_44690b
push 1
push 1
push 01194h
push offset aGw_clr1
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
push ebx
push -1
push -1
push -1
push -1
push -1
push -1
push offset aGw_clr1
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 020h
mov dword ptr ds:[_ZN9CGangWars5StateE], 3
mov dword ptr ds:[_ZN9CGangWars11TimeStartedE], ecx
jmp near ptr loc_44691c
loc_4467c8:
mov edx, dword ptr ds:[_ZN9CGangWars11TimeStartedE]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 02710h
cmp eax, edx
jbe near ptr loc_446910
mov eax, dword ptr ds:[_ZN9CGangWars11WarFerocityE]
inc eax
xor ecx, ecx
cmp eax, ebx
setl cl
push 1
dec ecx
and eax, ecx
push eax
call near ptr _ZN9CGangWars16CreateAttackWaveEii
add esp, 8
test al, al
je near ptr loc_446910
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[_ZN9CGangWars5StateE], 4
mov dword ptr ds:[_ZN9CGangWars11TimeStartedE], edx
jmp near ptr loc_44691c
loc_44681f:
call near ptr _ZN9CGangWars18AttackWaveOvercomeEv
test al, al
je near ptr loc_446910
push ebx
push ebx
call near ptr _ZN9CGangWars23ReleasePedsInAttackWaveEbb
call near ptr _ZN9CGangWars23ReleaseCarsInAttackWaveEv
push 03E99999Ah
call near ptr _ZN9CGangWars29MakePlayerGainInfluenceInZoneEf
add esp, 0Ch
test al, al
jne near ptr loc_44690b
push 1
push 1
push 01194h
push offset aGw_clr2
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
push ebx
push -1
push -1
push -1
push -1
push -1
push -1
push offset aGw_clr2
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 020h
mov dword ptr ds:[_ZN9CGangWars5StateE], 5
mov dword ptr ds:[_ZN9CGangWars11TimeStartedE], eax
jmp short loc_44691c
loc_4468a9:
mov ecx, dword ptr ds:[_ZN9CGangWars11TimeStartedE]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 02710h
cmp eax, ecx
jbe short loc_446910
mov eax, dword ptr ds:[_ZN9CGangWars11WarFerocityE]
add eax, 2
xor edx, edx
cmp eax, ebx
setl dl
push 2
dec edx
and eax, edx
push eax
call near ptr _ZN9CGangWars16CreateAttackWaveEii
add esp, 8
test al, al
je short loc_446910
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[_ZN9CGangWars5StateE], 6
mov dword ptr ds:[_ZN9CGangWars11TimeStartedE], eax
jmp short loc_44691c
loc_4468f5:
call near ptr _ZN9CGangWars18AttackWaveOvercomeEv
test al, al
je short loc_446910
push 03F800000h
call near ptr _ZN9CGangWars29MakePlayerGainInfluenceInZoneEf
add esp, 4
loc_44690b:
call near ptr _ZN9CGangWars27DoStuffWhenPlayerVictoriousEv
loc_446910:
cmp dword ptr ds:[_ZN9CGangWars5StateE], ebx
je near ptr loc_446ab2
loc_44691c:
lea ecx, [esp + 8]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
mov edx, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
movsx ecx, word ptr [edx + 010h]
mov dword ptr [esp + 0Ch], ecx
add esp, 8
fild dword ptr [esp + 4]
fsub dword ptr ds:[unk_858b40]
fcomp dword ptr [eax]
fnstsw ax
test ah, 041h
jp near ptr loc_4469e6
lea edx, [esp + 014h]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
mov ecx, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
movsx edx, word ptr [ecx + 016h]
mov dword ptr [esp + 0Ch], edx
add esp, 8
fild dword ptr [esp + 4]
fadd dword ptr ds:[unk_858b40]
fcomp dword ptr [eax]
fnstsw ax
test ah, 1
jne short loc_4469e6
lea eax, [esp + 020h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
mov ecx, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
movsx edx, word ptr [ecx + 012h]
mov dword ptr [esp + 0Ch], edx
add esp, 8
fild dword ptr [esp + 4]
fsub dword ptr ds:[unk_858b40]
fcomp dword ptr [eax + 4]
fnstsw ax
test ah, 041h
jp short loc_4469e6
lea eax, [esp + 02Ch]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
mov ecx, dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE]
movsx edx, word ptr [ecx + 018h]
mov dword ptr [esp + 0Ch], edx
add esp, 8
fild dword ptr [esp + 4]
fadd dword ptr ds:[unk_858b40]
fcomp dword ptr [eax + 4]
fnstsw ax
test ah, 1
jne short loc_4469e6
mov al, 1
jmp short loc_4469e8
loc_4469e6:
xor al, al
loc_4469e8:
cmp dword ptr ds:[_ZN5CGame8currAreaE], ebx
jne short loc_4469f4
db 03Ah,0C3h ; cmp al, bl
je short loc_446a03
loc_4469f4:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[_ZN9CGangWars14LastTimeInAreaE], eax
jmp near ptr loc_446aaa
loc_446a03:
mov edx, dword ptr ds:[_ZN9CGangWars14LastTimeInAreaE]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
sub eax, edx
sub ecx, edx
cmp eax, 07530h
jbe short loc_446a55
push ebx
push 1
mov dword ptr ds:[_ZN9CGangWars5StateE], ebx
mov dword ptr ds:[_ZN9CGangWars11ProvocationE], 0
call near ptr _ZN9CGangWars23ReleasePedsInAttackWaveEbb
call near ptr _ZN9CGangWars23ReleaseCarsInAttackWaveEv
push ebx
call near ptr _ZN9CTheZones24FillZonesWithGangColoursEb
add esp, 0Ch
push 1
push 1
push 01194h
push offset aGw_flee
jmp short loc_446a72
loc_446a55:
cmp eax, 02710h
jbe short loc_446aaa
cmp ecx, 02710h
ja short loc_446aaa
push 1
push 1
push 01194h
push offset aGw_warn
loc_446a72:
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
push ebx
push -1
push -1
push -1
push -1
push -1
push -1
mov ecx, offset TheText
push offset aGw_warn
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
add esp, 020h
loc_446aaa:
cmp dword ptr ds:[_ZN9CGangWars5StateE], ebx
jne short loc_446ada
loc_446ab2:
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
jne short loc_446ada
lea ecx, [esp + 02Ch]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 8]
fcomp dword ptr ds:[unk_858f4c]
add esp, 8
fnstsw ax
test ah, 041h
jne short loc_446af7
loc_446ada:
fld dword ptr ds:[_ZN9CGangWars18TimeTillNextAttackE]
fcomp dword ptr ds:[unk_859928]
fnstsw ax
test ah, 041h
je short loc_446af7
mov dword ptr ds:[_ZN9CGangWars18TimeTillNextAttackE], 046EA6000h
loc_446af7:
mov eax, dword ptr ds:[_ZN9CGangWars6State2E]
sub eax, ebx
je near ptr loc_446d7a
dec eax
je near ptr loc_446c5c
dec eax
jne near ptr loc_446e4b
call near ptr _ZN9CGangWars18AttackWaveOvercomeEv
test al, al
je near ptr loc_446ba2
mov dword ptr ds:[_ZN9CGangWars6State2E], ebx
call near ptr _ZN9CGangWars27CalculateTimeTillNextAttackEv
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_446b3c
fadd dword ptr ds:[unk_858c54]
loc_446b3c:
push 1
fstp dword ptr ds:[_ZN9CGangWars18TimeTillNextAttackE]
push 1
push 01194h
push offset aGw_won
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
push ebx
push -1
push -1
push -1
push -1
push -1
push -1
push offset aGw_won
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
push 0Ah
call near ptr _ZN9CGangWars31StrengthenPlayerInfluenceInZoneEi
push ebx
call near ptr _ZN9CTheZones24FillZonesWithGangColoursEb
push ebx
push 1
call near ptr _ZN9CGangWars23ReleasePedsInAttackWaveEbb
add esp, 030h
jmp near ptr loc_446e4b
loc_446ba2:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add dword ptr ds:[_ZN9CGangWars10FightTimerE], eax
jns near ptr loc_446e4b
mov dword ptr ds:[_ZN9CGangWars6State2E], ebx
call near ptr _ZN9CGangWars27CalculateTimeTillNextAttackEv
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_446be2
fadd dword ptr ds:[unk_858c54]
loc_446be2:
push 1
fstp dword ptr ds:[_ZN9CGangWars18TimeTillNextAttackE]
push 1
push 01194h
push offset aGw_slow
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
push ebx
push -1
push -1
push -1
push -1
push -1
push -1
push offset aGw_slow
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
push ebx
push 1
call near ptr _ZN9CGangWars23ReleasePedsInAttackWaveEbb
lea edx, [eax + eax*2]
mov eax, dword ptr ds:[_ZN9CGangWars5Gang1E]
push edx
push eax
call near ptr _ZN9CGangWars28MakeEnemyGainInfluenceInZoneEii
push ebx
call near ptr _ZN9CTheZones24FillZonesWithGangColoursEb
push 041F00000h
push 044h
call near ptr _ZN6CStats13DecrementStatEtf
add esp, 03Ch
jmp near ptr loc_446e4b
loc_446c5c:
push offset _ZN9CGangWars13PointOfAttackE
lea ecx, [esp + 030h]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
add esp, 8
push eax
lea edx, [esp + 028h]
push edx
call near ptr CVector__Sub
fld dword ptr [eax + 4]
fld dword ptr [eax]
add esp, 0Ch
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[fVehicleLODDistance]
fnstsw ax
test ah, 5
jp short loc_446cca
push ebx
call near ptr _ZN9CGangWars20CreateDefendingGroupEi
add esp, 4
test al, al
je near ptr loc_446e4b
add dword ptr ds:[_ZN9CGangWars10FightTimerE], 07530h
mov dword ptr ds:[_ZN9CGangWars6State2E], 2
jmp near ptr loc_446e4b
loc_446cca:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add dword ptr ds:[_ZN9CGangWars10FightTimerE], eax
jns near ptr loc_446e4b
push 1
push 1
push 01194h
push offset aGw_nosh
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
push ebx
push -1
push -1
push -1
push -1
push -1
push -1
push offset aGw_nosh
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
mov eax, dword ptr ds:[_ZN9CGangWars5Gang1E]
push 01Eh
push eax
mov dword ptr ds:[_ZN9CGangWars6State2E], ebx
call near ptr _ZN9CGangWars28MakeEnemyGainInfluenceInZoneEii
push ebx
call near ptr _ZN9CTheZones24FillZonesWithGangColoursEb
call near ptr _ZN9CGangWars27CalculateTimeTillNextAttackEv
test eax, eax
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
jge short loc_446d60
fadd dword ptr ds:[unk_858c54]
loc_446d60:
push 041F00000h
fstp dword ptr ds:[_ZN9CGangWars18TimeTillNextAttackE]
push 044h
call near ptr _ZN6CStats13DecrementStatEtf
add esp, 034h
jmp near ptr loc_446e4b
loc_446d7a:
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
jne near ptr loc_446e4b
cmp byte ptr ds:[_ZN9CGangWars16bTrainingMissionE], bl
jne near ptr loc_446e4b
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_446dd2
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 3
je near ptr loc_446e4b
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 4
je short loc_446e4b
loc_446dd2:
cmp dword ptr ds:[_ZN9CGangWars5StateE], ebx
jne short loc_446e33
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
cmp word ptr ds:[_ZN8CWeather13WeatherRegionE], 1
jne short loc_446e0f
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_446e27
fadd dword ptr ds:[unk_858c54]
jmp short loc_446e27
loc_446e0f:
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_446e21
fadd dword ptr ds:[unk_858c54]
loc_446e21:
fmul dword ptr ds:[unk_859934]
loc_446e27:
fsubr dword ptr ds:[_ZN9CGangWars18TimeTillNextAttackE]
fstp dword ptr ds:[_ZN9CGangWars18TimeTillNextAttackE]
loc_446e33:
fld dword ptr ds:[_ZN9CGangWars18TimeTillNextAttackE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_446e4b
call near ptr _ZN9CGangWars21StartDefensiveGangWarEv
loc_446e4b:
mov eax, dword ptr ds:[_ZN9CGangWars9RadarBlipE]
cmp eax, ebx
je short loc_446ece
mov ecx, dword ptr ds:[_ZN9CGangWars6State2E]
cmp ecx, ebx
je short loc_446ebf
cmp ecx, 2
je short loc_446ebf
mov edx, dword ptr ds:[_ZN9CGangWars10FightTimerE]
cmp edx, 01D4C0h
mov ecx, 7
jle short loc_446e7d
mov ecx, 0Ah
jmp short loc_446e99
loc_446e7d:
cmp edx, 0EA60h
jle short loc_446e8c
mov ecx, 9
jmp short loc_446e99
loc_446e8c:
cmp edx, 07530h
jle short loc_446e99
mov ecx, 8
loc_446e99:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr edx, cl
test dl, 1
je short loc_446eb2
push ebx
push eax
call near ptr _ZN6CRadar17ChangeBlipDisplayEi12eBlipDisplay
add esp, 8
jmp short loc_446ece
loc_446eb2:
push 2
push eax
call near ptr _ZN6CRadar17ChangeBlipDisplayEi12eBlipDisplay
add esp, 8
jmp short loc_446ece
loc_446ebf:
push eax
call near ptr _ZN6CRadar9ClearBlipEi
add esp, 4
mov dword ptr ds:[_ZN9CGangWars9RadarBlipE], ebx
loc_446ece:
cmp dword ptr ds:[_ZN9CGangWars6State2E], ebx
je short loc_446f42
lea eax, [esp + 02Ch]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax]
fsub dword ptr ds:[_ZN9CGangWars13PointOfAttackE]
add esp, 8
fld dword ptr [eax + 4]
fsub dword ptr ds:[unk_96abcc]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
fcomp dword ptr ds:[fTrainPlaneLODDistance]
fnstsw ax
test ah, 5
jp short loc_446f3c
cmp byte ptr ds:[_ZN9CGangWars16bPlayerIsClosebyE], bl
jne short loc_446f42
lea ecx, [esp + 02Ch]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
push eax
call near ptr _ZN10CStreaming22StreamZoneModels_GangsERK7CVector
add esp, 0Ch
mov byte ptr ds:[_ZN9CGangWars16bPlayerIsClosebyE], 1
pop ebx
add esp, 034h
ret
loc_446f3c:
mov byte ptr ds:[_ZN9CGangWars16bPlayerIsClosebyE], bl
loc_446f42:
pop ebx
add esp, 034h
ret
db 090h
loc_446f48:
dd offset loc_4466c5
db 0E6h,066h,044h,00h,039h,067h,044h,00h,0C8h,067h,044h,00h,01Fh,068h,044h,00h
db 0A9h,068h,044h,00h,0F5h,068h,044h,00h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
