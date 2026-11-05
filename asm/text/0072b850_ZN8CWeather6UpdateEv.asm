.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?updateTownID@CWeather@@QAEXPAURwV3D@@@Z:near
extern CWaterManager__WaveLevel:byte
extern _Pi:byte
extern _Z13FindPlayerPedi:near
extern _ZN10CCullZones12PlayerNoRainEv:near
extern _ZN10CCullZones9CamNoRainEv:near
extern _ZN10CSpecialFX15bSnapShotActiveE:byte
extern _ZN10CTimeCycle20m_CurrentStoredValueE:byte
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN12CPostEffects22m_fHeatHazeFXFadeSpeedE:byte
extern _ZN12CPostEffects24m_HeatHazeFXHourOfDayEndE:byte
extern _ZN12CPostEffects26m_HeatHazeFXHourOfDayStartE:byte
extern _ZN12CPostEffects36m_fHeatHazeFXInsideBuildingFadeSpeedE:byte
extern _ZN21CAEWeatherAudioEntity13AddAudioEventEi:near
extern _ZN21CAEWeatherAudioEntity7ServiceEv:near
extern _ZN4CPad10StartShakeEshj:near
extern _ZN4CPad6GetPadEi:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN6CClock20ms_nGameClockSecondsE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CReplay4ModeE:byte
extern _ZN8CWeather14LightningFlashE:byte
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
extern _ZN8CWeather14UnderWaternessE:byte
extern _ZN8CWeather17ForcedWeatherTypeE:byte
extern _ZN8CWeather17WeatherTypeInListE:byte
extern _ZN8CWeather18InterpolationValueE:byte
extern _ZN8CWeather18UpdateInTunnelnessEv:near
extern _ZN8CWeather4RainE:byte
extern _ZN8CWeather4WindE:byte
extern _ZN8CWeather7AddRainEv:near
extern _ZN8CWeather7WindDirE:byte
extern _ZN8CWeather8WetRoadsE:byte
extern _ZN8CWeather9FoggynessE:byte
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _rand:near
extern fOne:byte
extern fZero:byte
extern sub_72a520:near
extern unk_858b1c:byte
extern unk_858b4c:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c24:byte
extern unk_858c54:byte
extern unk_858c58:byte
extern unk_858c84:byte
extern unk_858cb0:byte
extern unk_858cc4:byte
extern unk_858ee8:byte
extern unk_858f48:byte
extern unk_858f4c:byte
extern unk_859044:byte
extern unk_859994:byte
extern unk_859aa0:byte
extern unk_85c6d4:byte
extern unk_863990:byte
extern unk_86c3c0:byte
extern unk_8d5e50:byte
extern unk_8d5ff4:byte
extern unk_8d5ff8:byte
extern unk_8d6038:byte
extern unk_8d6078:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b7c540:byte
extern unk_b7ca58:byte
extern unk_c812a8:byte
extern unk_c812bc:byte
extern unk_c812c0:byte
extern unk_c812c4:byte
extern unk_c812c8:byte
extern unk_c812cd:byte
extern unk_c812d0:byte
extern unk_c812d8:byte
extern unk_c812dc:byte
extern unk_c812e0:byte
extern unk_c812e4:byte
extern unk_c812ec:byte
extern unk_c812f4:byte
extern unk_c812f8:byte
extern unk_c812fc:byte
extern unk_c81304:byte
extern unk_c81338:byte
extern unk_c81360:byte
extern unk_c81440:byte
extern unk_c81444:byte
extern unk_c81448:byte
extern windVelocY:byte
extern windVelocZ:byte
public _ZN8CWeather6UpdateEv
public loc_72b866
public loc_72b8e6
public loc_72b8eb
public loc_72b910
public loc_72b932
public loc_72b947
public loc_72b955
public loc_72b960
public loc_72b96e
public loc_72b980
public loc_72b990
public loc_72ba08
public loc_72ba36
public loc_72ba88
public loc_72bad4
public loc_72bae9
public loc_72baf7
public loc_72bb12
public loc_72bb17
public loc_72bb1e
public loc_72bb25
public loc_72bb87
public loc_72bb93
public loc_72bb9f
public loc_72bbab
public loc_72bbbf
public loc_72bbcb
public loc_72bbd7
public loc_72bbe1
public loc_72bbf3
public loc_72bbfb
public loc_72bc07
public loc_72bc15
public loc_72bc2f
public loc_72bc79
public loc_72bc90
public loc_72bc92
public loc_72bc98
public loc_72bcae
public loc_72bcc2
public loc_72bcf2
public loc_72bd09
public loc_72bd0b
public loc_72bd11
public loc_72bd6e
public loc_72bd78
public loc_72bdd1
public loc_72bde9
public loc_72bdfb
public loc_72be07
public loc_72be19
public loc_72be2b
public loc_72be3d
public loc_72be55
public loc_72be84
public loc_72be96
public loc_72beb9
public loc_72becb
public loc_72bee9
public loc_72bf0d
public loc_72bf45
public loc_72bf59
public loc_72bf63
public loc_72bfb6
public loc_72bfc8
public loc_72c00f
public loc_72c021
public loc_72c064
public loc_72c0a6
public loc_72c0b0
public loc_72c0fb
public loc_72c11d
public loc_72c12f
public loc_72c145
public loc_72c157
public loc_72c19c
public loc_72c1bf
public loc_72c1c3
public loc_72c1c8
public loc_72c1f5
public loc_72c203
public loc_72c20e
public loc_72c22a
public loc_72c247
public loc_72c24f
public loc_72c255
public loc_72c26d
public loc_72c285
public loc_72c2a2
public loc_72c2a8
public loc_72c2c9
public loc_72c2f0
public loc_72c30e
public loc_72c31b
public loc_72c330
public loc_72c332
public loc_72c34e
public loc_72c350
public loc_72c37b
public loc_72c398
public loc_72c3e7
public loc_72c3f3
public loc_72c42d
public loc_72c53a
public loc_72c5b6
public loc_72c5d8
public loc_72c665
public loc_72c66b
public loc_72c68e
public loc_72c690
public loc_72c6b7
public loc_72c6c8
public loc_72c6f0
public loc_72c6fa
public loc_72c715
public loc_72c71b
public loc_72c738
public loc_72c759
public loc_72c765
public loc_72c782
public loc_72c7a1
public loc_72c7c0
public loc_72c80b
public loc_72c858
public loc_72c881
.text segment byte public use32 'CODE'
_ZN8CWeather6UpdateEv:
mov al, byte ptr ds:[_ZN6CTimer14m_FrameCounterE]
sub esp, 0Ch
test al, 0Fh
jne short loc_72b866
push 0
call near ptr ?updateTownID@CWeather@@QAEXPAURwV3D@@@Z
add esp, 4
loc_72b866:
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je near ptr loc_72b960
movzx eax, byte ptr ds:[_ZN6CClock20ms_nGameClockSecondsE]
movzx ecx, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], ecx
fmul dword ptr ds:[unk_859044]
fiadd dword ptr [esp + 8]
fmul dword ptr ds:[unk_859044]
fst dword ptr [esp + 8]
fcomp dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fnstsw ax
test ah, 5
jp near ptr loc_72b947
push 0
call near ptr ?updateTownID@CWeather@@QAEXPAURwV3D@@@Z
mov cx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
mov ax, word ptr ds:[_ZN8CWeather17ForcedWeatherTypeE]
add esp, 4
test ax, ax
mov dx, cx
mov word ptr ds:[_ZN8CWeather14OldWeatherTypeE], dx
jge short loc_72b932
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_72b8e6
add eax, 030h
jmp short loc_72b8eb
loc_72b8e6:
mov eax, offset unk_b6f02c
loc_72b8eb:
fld dword ptr [eax + 8]
fcomp dword ptr ds:[unk_858f4c]
fnstsw ax
test ah, 5
jp short loc_72b955
mov eax, dword ptr ds:[_ZN8CWeather17WeatherTypeInListE]
lea ecx, [eax + 1]
and ecx, 08000003Fh
jns short loc_72b910
dec ecx
or ecx, 0FFFFFFC0h
inc ecx
loc_72b910:
mov dword ptr ds:[_ZN8CWeather17WeatherTypeInListE], ecx
call near ptr sub_72a520
movsx cx, byte ptr [eax + ecx*1]
mov eax, dword ptr [esp + 8]
mov word ptr ds:[_ZN8CWeather14NewWeatherTypeE], cx
mov dword ptr ds:[_ZN8CWeather18InterpolationValueE], eax
jmp short loc_72b96e
loc_72b932:
mov cx, ax
mov eax, dword ptr [esp + 8]
mov word ptr ds:[_ZN8CWeather14NewWeatherTypeE], cx
mov dword ptr ds:[_ZN8CWeather18InterpolationValueE], eax
jmp short loc_72b96e
loc_72b947:
mov dx, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
mov cx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
loc_72b955:
mov eax, dword ptr [esp + 8]
mov dword ptr ds:[_ZN8CWeather18InterpolationValueE], eax
jmp short loc_72b96e
loc_72b960:
mov dx, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
mov cx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
loc_72b96e:
cmp cx, 010h
push ebx
push esi
je short loc_72b980
cmp cx, 8
jne near ptr loc_72baf7
loc_72b980:
cmp dx, 010h
je short loc_72b990
cmp dx, 8
jne near ptr loc_72baf7
loc_72b990:
call near ptr _ZN10CCullZones9CamNoRainEv
test al, al
jne near ptr loc_72bae9
call near ptr _ZN10CCullZones12PlayerNoRainEv
test al, al
jne near ptr loc_72bae9
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp near ptr loc_72bae9
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne near ptr loc_72bae9
mov al, byte ptr ds:[unk_c812cd]
test al, al
je near ptr loc_72ba88
call near ptr _rand
and eax, 0FFh
cmp eax, 018h
jge short loc_72ba36
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
sub eax, dword ptr ds:[unk_c812c8]
cmp eax, 014h
mov byte ptr ds:[unk_c812cd], 0
mov ecx, 014h
ja short loc_72ba08
mov ecx, eax
loc_72ba08:
mov eax, 014h
sub eax, ecx
imul eax, eax, 096h
mov dword ptr ds:[unk_c812c4], ecx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, ecx
mov dword ptr ds:[unk_c812c0], eax
mov byte ptr ds:[_ZN8CWeather14LightningFlashE], 0
mov esi, ecx
jmp near ptr loc_72bb17
loc_72ba36:
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edx, dword ptr ds:[unk_c812bc]
mov ecx, esi
sub ecx, edx
cmp ecx, 032h
jbe near ptr loc_72bb12
mov bl, byte ptr ds:[_ZN8CWeather14LightningFlashE]
call near ptr _rand
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov cx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
and al, 1
mov byte ptr ds:[_ZN8CWeather14LightningFlashE], al
db 03Ah,0D8h ; cmp bl, al
mov eax, dword ptr ds:[unk_c812c0]
je near ptr loc_72bb1e
mov edx, esi
mov dword ptr ds:[unk_c812bc], edx
jmp near ptr loc_72bb1e
loc_72ba88:
call near ptr _rand
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dx, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
and eax, 0FFFFh
cmp eax, 0C8h
jge short loc_72bad4
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov ecx, esi
mov dword ptr ds:[unk_c812c8], eax
mov eax, dword ptr ds:[unk_c812c0]
mov dword ptr ds:[unk_c812bc], ecx
mov cx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
mov byte ptr ds:[unk_c812cd], 1
mov byte ptr ds:[_ZN8CWeather14LightningFlashE], 1
jmp short loc_72bb25
loc_72bad4:
mov cx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
mov eax, dword ptr ds:[unk_c812c0]
mov byte ptr ds:[_ZN8CWeather14LightningFlashE], 0
jmp short loc_72bb25
loc_72bae9:
mov dx, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
mov cx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
loc_72baf7:
mov eax, dword ptr ds:[unk_c812c0]
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov byte ptr ds:[_ZN8CWeather14LightningFlashE], 0
mov byte ptr ds:[unk_c812cd], 0
jmp short loc_72bb25
loc_72bb12:
mov eax, dword ptr ds:[unk_c812c0]
loc_72bb17:
mov cx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
loc_72bb1e:
mov dx, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
loc_72bb25:
test eax, eax
je short loc_72bb87
cmp esi, eax
jbe short loc_72bb87
push 08Dh
mov ecx, offset unk_c81360
call near ptr _ZN21CAEWeatherAudioEntity13AddAudioEventEi
mov eax, dword ptr ds:[unk_c812c4]
xor edx, edx
mov dl, al
add dl, 028h
shl dl, 1
push 0
lea eax, [eax + eax*4]
lea ecx, [eax*8 + 064h]
push edx
push ecx
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad10StartShakeEshj
mov dx, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
mov cx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_c812c0], 0
loc_72bb87:
cmp dx, 010h
je short loc_72bb93
cmp dx, 8
jne short loc_72bbbf
loc_72bb93:
cmp cx, 010h
je short loc_72bb9f
cmp cx, 8
jne short loc_72bbab
loc_72bb9f:
mov dword ptr ds:[_ZN8CWeather8WetRoadsE], 03F800000h
jmp short loc_72bbe1
loc_72bbab:
fld dword ptr ds:[fOne]
fsub dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fstp dword ptr ds:[_ZN8CWeather8WetRoadsE]
jmp short loc_72bbe1
loc_72bbbf:
cmp cx, 010h
je short loc_72bbcb
cmp cx, 8
jne short loc_72bbd7
loc_72bbcb:
mov eax, dword ptr ds:[_ZN8CWeather18InterpolationValueE]
mov dword ptr ds:[_ZN8CWeather8WetRoadsE], eax
jmp short loc_72bbe1
loc_72bbd7:
mov dword ptr ds:[_ZN8CWeather8WetRoadsE], 0
loc_72bbe1:
cmp cx, 010h
fld dword ptr ds:[fZero]
je short loc_72bbf3
cmp cx, 8
jne short loc_72bbfb
loc_72bbf3:
fstp st(0)
fld dword ptr ds:[_ZN8CWeather18InterpolationValueE]
loc_72bbfb:
cmp dx, 010h
je short loc_72bc07
cmp dx, 8
jne short loc_72bc15
loc_72bc07:
fld dword ptr ds:[fOne]
fsub dword ptr ds:[_ZN8CWeather18InterpolationValueE]
faddp st(1), st(0)
loc_72bc15:
mov eax, esi
shr eax, 0Dh
and eax, 3
test eax, eax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
jge short loc_72bc2f
fadd dword ptr ds:[unk_858c54]
loc_72bc2f:
fmul dword ptr ds:[unk_858b1c]
fadd dword ptr ds:[unk_858cb0]
fst dword ptr [esp + 0Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b4c]
fld st(0)
fld dword ptr [esp + 010h]
fsub dword ptr ds:[_ZN8CWeather4RainE]
fld st(0)
fabs
fcomp st(2)
fnstsw ax
test ah, 5
jp short loc_72bc79
mov eax, dword ptr [esp + 010h]
fstp st(0)
mov dword ptr ds:[_ZN8CWeather4RainE], eax
jmp short loc_72bc98
loc_72bc79:
fcomp dword ptr ds:[fZero]
fld dword ptr ds:[_ZN8CWeather4RainE]
fnstsw ax
test ah, 041h
jne short loc_72bc90
fadd st(0), st(1)
jmp short loc_72bc92
loc_72bc90:
fsub st(0), st(1)
loc_72bc92:
fstp dword ptr ds:[_ZN8CWeather4RainE]
loc_72bc98:
cmp cx, 013h
fstp st(0)
fld dword ptr ds:[fZero]
jne short loc_72bcae
fstp st(0)
fld dword ptr ds:[_ZN8CWeather18InterpolationValueE]
loc_72bcae:
cmp dx, 013h
jne short loc_72bcc2
fld dword ptr ds:[fOne]
fsub dword ptr ds:[_ZN8CWeather18InterpolationValueE]
faddp st(1), st(0)
loc_72bcc2:
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
fld dword ptr [esp + 010h]
fsub dword ptr ds:[unk_c812f4]
fld st(0)
fabs
fcomp st(2)
fnstsw ax
test ah, 5
jp short loc_72bcf2
mov eax, dword ptr [esp + 010h]
fstp st(0)
mov dword ptr ds:[unk_c812f4], eax
jmp short loc_72bd11
loc_72bcf2:
fcomp dword ptr ds:[fZero]
fld dword ptr ds:[unk_c812f4]
fnstsw ax
test ah, 041h
jne short loc_72bd09
fadd st(0), st(1)
jmp short loc_72bd0b
loc_72bd09:
fsub st(0), st(1)
loc_72bd0b:
fstp dword ptr ds:[unk_c812f4]
loc_72bd11:
cmp dx, 1
fstp st(0)
je short loc_72bd6e
cmp dx, 3
je short loc_72bd6e
cmp dx, 0Eh
je short loc_72bd6e
cmp dx, 5
je short loc_72bd6e
cmp dx, 0Ah
je short loc_72bd6e
cmp dx, 012h
je short loc_72bd6e
test dx, dx
je short loc_72bd6e
cmp dx, 2
je short loc_72bd6e
cmp dx, 0Dh
je short loc_72bd6e
cmp dx, 6
je short loc_72bd6e
cmp dx, 0Bh
je short loc_72bd6e
cmp dx, 011h
je short loc_72bd6e
fld dword ptr ds:[fOne]
fsub dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fstp dword ptr ds:[unk_c81304]
jmp short loc_72bd78
loc_72bd6e:
mov dword ptr ds:[unk_c81304], 0
loc_72bd78:
cmp cx, 1
je short loc_72bdd1
cmp cx, 3
je short loc_72bdd1
cmp cx, 0Eh
je short loc_72bdd1
cmp cx, 5
je short loc_72bdd1
cmp cx, 0Ah
je short loc_72bdd1
cmp cx, 012h
je short loc_72bdd1
test cx, cx
je short loc_72bdd1
cmp cx, 2
je short loc_72bdd1
cmp cx, 0Dh
je short loc_72bdd1
cmp cx, 6
je short loc_72bdd1
cmp cx, 0Bh
je short loc_72bdd1
cmp cx, 011h
je short loc_72bdd1
fld dword ptr ds:[unk_c81304]
fadd dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fstp dword ptr ds:[unk_c81304]
loc_72bdd1:
cmp dx, 9
je short loc_72bde9
cmp dx, 013h
je short loc_72bde9
mov dword ptr ds:[_ZN8CWeather9FoggynessE], 0
jmp short loc_72bdfb
loc_72bde9:
fld dword ptr ds:[fOne]
fsub dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fstp dword ptr ds:[_ZN8CWeather9FoggynessE]
loc_72bdfb:
cmp cx, 9
je short loc_72be07
cmp cx, 013h
jne short loc_72be19
loc_72be07:
fld dword ptr ds:[_ZN8CWeather9FoggynessE]
fadd dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fstp dword ptr ds:[_ZN8CWeather9FoggynessE]
loc_72be19:
cmp dx, 9
je short loc_72be2b
mov dword ptr ds:[unk_c812fc], 0
jmp short loc_72be3d
loc_72be2b:
fld dword ptr ds:[fOne]
fsub dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fstp dword ptr ds:[unk_c812fc]
loc_72be3d:
cmp cx, 9
jne short loc_72be55
fld dword ptr ds:[unk_c812fc]
fadd dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fstp dword ptr ds:[unk_c812fc]
loc_72be55:
test dx, dx
je short loc_72be84
cmp dx, 2
je short loc_72be84
cmp dx, 0Dh
je short loc_72be84
cmp dx, 6
je short loc_72be84
cmp dx, 0Bh
je short loc_72be84
cmp dx, 011h
je short loc_72be84
mov dword ptr ds:[unk_c812f8], 0
jmp short loc_72be96
loc_72be84:
fld dword ptr ds:[fOne]
fsub dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fstp dword ptr ds:[unk_c812f8]
loc_72be96:
test cx, cx
je short loc_72beb9
cmp cx, 2
je short loc_72beb9
cmp cx, 0Dh
je short loc_72beb9
cmp cx, 6
je short loc_72beb9
cmp cx, 0Bh
je short loc_72beb9
cmp cx, 011h
jne short loc_72becb
loc_72beb9:
fld dword ptr ds:[unk_c812f8]
fadd dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fstp dword ptr ds:[unk_c812f8]
loc_72becb:
cmp dx, 4
mov bl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
je short loc_72bee9
cmp dx, 0Fh
je short loc_72bee9
cmp dx, 0Ch
je short loc_72bee9
cmp dx, 7
jne short loc_72bf59
loc_72bee9:
cmp cx, 1
je short loc_72bf0d
cmp cx, 3
je short loc_72bf0d
cmp cx, 0Eh
je short loc_72bf0d
cmp cx, 5
je short loc_72bf0d
cmp cx, 0Ah
je short loc_72bf0d
cmp cx, 012h
jne short loc_72bf59
loc_72bf0d:
fld dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp short loc_72bf59
cmp bl, 6
jbe short loc_72bf59
cmp bl, 015h
jae short loc_72bf59
fld dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fsub dword ptr ds:[unk_858c84]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_72bf45
fchs
loc_72bf45:
fmul dword ptr ds:[unk_858b90]
fsubr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c812e4]
jmp short loc_72bf63
loc_72bf59:
mov dword ptr ds:[unk_c812e4], 0
loc_72bf63:
test dx, dx
je short loc_72bfb6
cmp dx, 2
je short loc_72bfb6
cmp dx, 0Dh
je short loc_72bfb6
cmp dx, 6
je short loc_72bfb6
cmp dx, 0Bh
je short loc_72bfb6
cmp dx, 011h
je short loc_72bfb6
cmp dx, 1
je short loc_72bfb6
cmp dx, 3
je short loc_72bfb6
cmp dx, 0Eh
je short loc_72bfb6
cmp dx, 5
je short loc_72bfb6
cmp dx, 0Ah
je short loc_72bfb6
cmp dx, 012h
je short loc_72bfb6
mov dword ptr ds:[unk_c812e0], 0
jmp short loc_72bfc8
loc_72bfb6:
fld dword ptr ds:[fOne]
fsub dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fstp dword ptr ds:[unk_c812e0]
loc_72bfc8:
test cx, cx
je short loc_72c00f
cmp cx, 2
je short loc_72c00f
cmp cx, 0Dh
je short loc_72c00f
cmp cx, 6
je short loc_72c00f
cmp cx, 0Bh
je short loc_72c00f
cmp cx, 011h
je short loc_72c00f
cmp cx, 1
je short loc_72c00f
cmp cx, 3
je short loc_72c00f
cmp cx, 0Eh
je short loc_72c00f
cmp cx, 5
je short loc_72c00f
cmp cx, 0Ah
je short loc_72c00f
cmp cx, 012h
jne short loc_72c021
loc_72c00f:
fld dword ptr ds:[unk_c812e0]
fadd dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fstp dword ptr ds:[unk_c812e0]
loc_72c021:
fld dword ptr ds:[unk_c812e0]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_72c0fb
mov eax, dword ptr ds:[_ZN10CTimeCycle20m_CurrentStoredValueE]
lea eax, [eax + eax*2]
fld dword ptr [eax*4 + unk_b7ca58]
fmul dword ptr ds:[unk_858f48]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_72c064
fstp st(0)
fld dword ptr ds:[fOne]
loc_72c064:
fmul dword ptr ds:[unk_c812e0]
fstp dword ptr ds:[unk_c812e0]
fld dword ptr ds:[fZero]
fcomp dword ptr ds:[unk_c812e0]
fnstsw ax
test ah, 041h
je short loc_72c0a6
fld dword ptr ds:[unk_c812e0]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_72c0b0
mov dword ptr ds:[unk_c812e0], 03F800000h
jmp short loc_72c0b0
loc_72c0a6:
mov dword ptr ds:[unk_c812e0], 0
loc_72c0b0:
mov al, byte ptr ds:[_ZN10CSpecialFX15bSnapShotActiveE]
test al, al
jne short loc_72c0fb
call near ptr _rand
mov dx, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
mov cx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
mov bl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and eax, 01Fh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86c3c0]
fsubr dword ptr ds:[fOne]
fmul dword ptr ds:[unk_c812e0]
fstp dword ptr ds:[unk_c812e0]
loc_72c0fb:
movsx eax, dx
cmp eax, 012h
je short loc_72c11d
cmp eax, 011h
je short loc_72c11d
cmp eax, 0Bh
je short loc_72c11d
test eax, eax
je short loc_72c11d
mov dword ptr ds:[unk_c812dc], 0
jmp short loc_72c12f
loc_72c11d:
fld dword ptr ds:[fOne]
fsub dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fstp dword ptr ds:[unk_c812dc]
loc_72c12f:
movsx eax, cx
cmp eax, 012h
je short loc_72c145
cmp eax, 011h
je short loc_72c145
cmp eax, 0Bh
je short loc_72c145
test eax, eax
jne short loc_72c157
loc_72c145:
fld dword ptr ds:[unk_c812dc]
fadd dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fstp dword ptr ds:[unk_c812dc]
loc_72c157:
fld dword ptr ds:[unk_c812dc]
push edi
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_72c2c9
movzx eax, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
mov edi, dword ptr ds:[_ZN12CPostEffects26m_HeatHazeFXHourOfDayStartE]
movzx esi, bl
cmp eax, dword ptr ds:[unk_8d6078]
push ebp
mov ebp, dword ptr ds:[_ZN12CPostEffects24m_HeatHazeFXHourOfDayEndE]
mov dword ptr [esp + 018h], eax
mov byte ptr [esp + 012h], 0
je short loc_72c19c
mov byte ptr [esp + 012h], 1
loc_72c19c:
mov eax, dword ptr ds:[_ZN12CPostEffects22m_fHeatHazeFXFadeSpeedE]
xor bl, bl
cmp esi, edi
mov dword ptr ds:[unk_c812d8], 0
mov byte ptr [esp + 013h], bl
mov dword ptr [esp + 014h], eax
jl short loc_72c1bf
cmp esi, ebp
jge short loc_72c1c3
mov bl, 1
loc_72c1bf:
cmp esi, ebp
jl short loc_72c1c8
loc_72c1c3:
mov byte ptr [esp + 013h], 1
loc_72c1c8:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
pop ebp
jne short loc_72c203
push -1
call near ptr _Z13FindPlayerPedi
mov cl, byte ptr [eax + 02Fh]
add esp, 4
test cl, cl
jne short loc_72c1f5
call near ptr _ZN10CCullZones9CamNoRainEv
test al, al
jne short loc_72c1f5
call near ptr _ZN10CCullZones12PlayerNoRainEv
test al, al
je short loc_72c20e
loc_72c1f5:
mov dx, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
mov cx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
loc_72c203:
mov eax, dword ptr ds:[_ZN12CPostEffects36m_fHeatHazeFXInsideBuildingFadeSpeedE]
mov dword ptr [esp + 010h], eax
jmp short loc_72c26d
loc_72c20e:
test bl, bl
je short loc_72c24f
mov al, byte ptr [esp + 0Eh]
test al, al
je short loc_72c22a
fld dword ptr ds:[unk_c81448]
fadd dword ptr [esp + 010h]
fstp dword ptr ds:[unk_c81448]
loc_72c22a:
fld dword ptr ds:[unk_c81448]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_72c247
mov dword ptr ds:[unk_c81448], 03F800000h
loc_72c247:
fld dword ptr ds:[unk_c81448]
jmp short loc_72c255
loc_72c24f:
fld dword ptr ds:[unk_c812d8]
loc_72c255:
mov al, byte ptr [esp + 0Fh]
test al, al
mov cx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
mov dx, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
je short loc_72c2a8
fstp st(0)
loc_72c26d:
mov al, byte ptr [esp + 0Eh]
test al, al
je short loc_72c285
fld dword ptr ds:[unk_c81448]
fsub dword ptr [esp + 010h]
fstp dword ptr ds:[unk_c81448]
loc_72c285:
fld dword ptr ds:[unk_c81448]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_72c2a2
mov dword ptr ds:[unk_c81448], 0
loc_72c2a2:
fld dword ptr ds:[unk_c81448]
loc_72c2a8:
fmul dword ptr ds:[unk_c812dc]
mov eax, dword ptr [esp + 014h]
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov bl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
fstp dword ptr ds:[unk_c812d8]
mov dword ptr ds:[unk_8d6078], eax
loc_72c2c9:
mov ax, word ptr ds:[unk_b7c540]
test ax, ax
movzx edi, ax
mov dword ptr [esp + 014h], edi
pop edi
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c58]
jne short loc_72c30e
mov dword ptr ds:[unk_c81444], 0
loc_72c2f0:
mov al, byte ptr ds:[unk_c81440]
test al, al
jne short loc_72c31b
fcom dword ptr ds:[unk_c81444]
fnstsw ax
test ah, 041h
jne short loc_72c34e
fstp dword ptr ds:[unk_c81444]
jmp short loc_72c350
loc_72c30e:
db 066h,03Dh,05Fh,00h ; cmp ax, 0x5f
jb short loc_72c2f0
mov byte ptr ds:[unk_c81440], 1
loc_72c31b:
fcom dword ptr ds:[unk_c81444]
fnstsw ax
test ah, 5
jp short loc_72c330
fstp dword ptr ds:[unk_c81444]
jmp short loc_72c332
loc_72c330:
fstp st(0)
loc_72c332:
fld dword ptr ds:[unk_c81444]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_72c350
mov byte ptr ds:[unk_c81440], 0
jmp short loc_72c350
loc_72c34e:
fstp st(0)
loc_72c350:
fld dword ptr ds:[unk_c81444]
fmul dword ptr ds:[unk_859994]
fst dword ptr ds:[unk_c81338]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_72c37b
mov dword ptr ds:[unk_c81338], 0
jmp short loc_72c398
loc_72c37b:
fld dword ptr ds:[unk_c81338]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_72c398
mov dword ptr ds:[unk_c81338], 03F800000h
loc_72c398:
movsx edx, dx
movsx eax, cx
fld dword ptr [edx*4 + unk_8d5e50]
fld dword ptr ds:[fOne]
fsub dword ptr ds:[_ZN8CWeather18InterpolationValueE]
fmulp st(1), st(0)
fld dword ptr [eax*4 + unk_8d5e50]
fmul dword ptr ds:[_ZN8CWeather18InterpolationValueE]
faddp st(1), st(0)
fstp dword ptr ds:[_ZN8CWeather4WindE]
fld dword ptr ds:[fOne]
fcomp dword ptr ds:[_ZN8CWeather4WindE]
fnstsw ax
test ah, 5
jp short loc_72c3e7
mov dword ptr ds:[unk_c812ec], 03F800000h
jmp short loc_72c3f3
loc_72c3e7:
mov ecx, dword ptr ds:[_ZN8CWeather4WindE]
mov dword ptr ds:[unk_c812ec], ecx
loc_72c3f3:
fld dword ptr ds:[unk_c812ec]
mov eax, esi
fmul dword ptr ds:[unk_858cb0]
mov edx, esi
shr eax, 0Ah
and edx, 03FFh
fst dword ptr ds:[_ZN8CWeather7WindDirE]
and eax, 0Fh
test edx, edx
fstp dword ptr ds:[windVelocY]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
jge short loc_72c42d
fadd dword ptr ds:[unk_858c54]
loc_72c42d:
fmul dword ptr ds:[unk_85c6d4]
lea ecx, [eax + 1]
and ecx, 0Fh
lea edx, [eax + 3]
fmul dword ptr ds:[_Pi]
and edx, 0Fh
fcos
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 0Ch]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [ecx*4 + unk_8d6038]
lea ecx, [eax + 4]
fld dword ptr [esp + 010h]
and ecx, 0Fh
fmul dword ptr [eax*4 + unk_8d6038]
faddp st(1), st(0)
fmul dword ptr ds:[unk_c812ec]
fmul dword ptr ds:[unk_858ee8]
fadd dword ptr ds:[_ZN8CWeather7WindDirE]
fld dword ptr [esp + 010h]
fmul dword ptr [edx*4 + unk_8d6038]
lea edx, [eax + 6]
fld dword ptr [esp + 0Ch]
and edx, 0Fh
fmul dword ptr [ecx*4 + unk_8d6038]
add eax, 7
and eax, 0Fh
faddp st(1), st(0)
fmul dword ptr ds:[unk_c812ec]
fmul dword ptr ds:[unk_858ee8]
fadd dword ptr ds:[windVelocY]
fld dword ptr [esp + 010h]
fmul dword ptr [edx*4 + unk_8d6038]
fld dword ptr [esp + 0Ch]
fmul dword ptr [eax*4 + unk_8d6038]
faddp st(1), st(0)
fmul dword ptr ds:[unk_c812ec]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr ds:[windVelocZ]
fld dword ptr ds:[unk_c812ec]
fsub dword ptr ds:[unk_858b8c]
fmul dword ptr ds:[unk_858ee8]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_72c5b6
mov eax, esi
mov ecx, esi
shr eax, 8
and ecx, 0FFh
and eax, 0Fh
test ecx, ecx
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
jge short loc_72c53a
fadd dword ptr ds:[unk_858c54]
loc_72c53a:
fmul dword ptr ds:[unk_859aa0]
lea edx, [eax + 1]
fld dword ptr ds:[fOne]
and edx, 0Fh
lea ecx, [eax + 3]
fsub st(0), st(1)
and ecx, 0Fh
fld st(1)
fmul dword ptr [edx*4 + unk_8d6038]
lea edx, [eax + 4]
fld st(1)
and edx, 0Fh
fmul dword ptr [eax*4 + unk_8d6038]
faddp st(1), st(0)
fmul st(0), st(3)
faddp st(5), st(0)
fld st(0)
fmul dword ptr [ecx*4 + unk_8d6038]
lea ecx, [eax + 6]
fld st(2)
and ecx, 0Fh
fmul dword ptr [edx*4 + unk_8d6038]
add eax, 7
and eax, 0Fh
faddp st(1), st(0)
fmul st(0), st(3)
faddp st(4), st(0)
fmul dword ptr [ecx*4 + unk_8d6038]
fxch st(1)
fmul dword ptr [eax*4 + unk_8d6038]
faddp st(1), st(0)
fmul st(0), st(1)
fadd dword ptr ds:[windVelocZ]
fstp dword ptr ds:[windVelocZ]
loc_72c5b6:
mov eax, esi
fstp st(0)
shr eax, 0Bh
and esi, 07FFh
and eax, 0Fh
test esi, esi
mov dword ptr [esp + 010h], esi
fild dword ptr [esp + 010h]
jge short loc_72c5d8
fadd dword ptr ds:[unk_858c54]
loc_72c5d8:
fmul dword ptr ds:[unk_863990]
inc eax
fmul dword ptr ds:[_Pi]
fcos
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr ds:[unk_858b8c]
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fmul dword ptr [eax*4 + unk_8d5ff4]
and eax, 0Fh
fxch st(1)
fmul dword ptr [eax*4 + unk_8d5ff8]
faddp st(1), st(0)
fst dword ptr [esp + 010h]
fmul st(0), st(2)
fstp dword ptr ds:[_ZN8CWeather7WindDirE]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fstp dword ptr ds:[windVelocY]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 010h]
fmul dword ptr ds:[windVelocZ]
fstp dword ptr ds:[windVelocZ]
fld dword ptr ds:[unk_c812ec]
fadd dword ptr ds:[unk_858c24]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_72c665
fstp st(0)
mov dword ptr ds:[CWaterManager__WaveLevel], 03F800000h
jmp short loc_72c66b
loc_72c665:
fstp dword ptr ds:[CWaterManager__WaveLevel]
loc_72c66b:
fld dword ptr ds:[fOne]
fsub dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fld dword ptr ds:[_ZN8CWeather4RainE]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_72c68e
fstp dword ptr ds:[_ZN8CWeather4RainE]
jmp short loc_72c690
loc_72c68e:
fstp st(0)
loc_72c690:
cmp bl, 014h
ja short loc_72c6f0
cmp bl, 013h
jbe short loc_72c6b7
movzx edx, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859044]
fstp dword ptr ds:[unk_c812a8]
jmp short loc_72c6fa
loc_72c6b7:
cmp bl, 6
jbe short loc_72c6c8
mov dword ptr ds:[unk_c812a8], 0
jmp short loc_72c6fa
loc_72c6c8:
cmp bl, 5
jbe short loc_72c6f0
movzx eax, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859044]
fsubr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c812a8]
jmp short loc_72c6fa
loc_72c6f0:
mov dword ptr ds:[unk_c812a8], 03F800000h
loc_72c6fa:
fld dword ptr ds:[_ZN8CWeather9FoggynessE]
fcomp dword ptr ds:[_ZN8CWeather4RainE]
fnstsw ax
test ah, 041h
jne short loc_72c715
fld dword ptr ds:[_ZN8CWeather9FoggynessE]
jmp short loc_72c71b
loc_72c715:
fld dword ptr ds:[_ZN8CWeather4RainE]
loc_72c71b:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_72c738
mov dword ptr ds:[unk_c812d0], 03F800000h
jmp short loc_72c765
loc_72c738:
fld dword ptr ds:[_ZN8CWeather9FoggynessE]
fcomp dword ptr ds:[_ZN8CWeather4RainE]
fnstsw ax
test ah, 041h
jne short loc_72c759
mov ecx, dword ptr ds:[_ZN8CWeather9FoggynessE]
mov dword ptr ds:[unk_c812d0], ecx
jmp short loc_72c765
loc_72c759:
mov edx, dword ptr ds:[_ZN8CWeather4RainE]
mov dword ptr ds:[unk_c812d0], edx
loc_72c765:
fld dword ptr ds:[unk_c812a8]
fcomp dword ptr ds:[_ZN8CWeather8WetRoadsE]
fnstsw ax
test ah, 041h
je short loc_72c782
mov eax, dword ptr ds:[_ZN8CWeather8WetRoadsE]
mov dword ptr ds:[unk_c812a8], eax
loc_72c782:
fld dword ptr ds:[unk_c812a8]
fcomp dword ptr ds:[_ZN8CWeather9FoggynessE]
fnstsw ax
test ah, 041h
je short loc_72c7a1
mov ecx, dword ptr ds:[_ZN8CWeather9FoggynessE]
mov dword ptr ds:[unk_c812a8], ecx
loc_72c7a1:
fld dword ptr ds:[unk_c812a8]
fcomp dword ptr ds:[_ZN8CWeather4RainE]
fnstsw ax
test ah, 041h
je short loc_72c7c0
mov edx, dword ptr ds:[_ZN8CWeather4RainE]
mov dword ptr ds:[unk_c812a8], edx
loc_72c7c0:
call near ptr _ZN8CWeather7AddRainEv
push -1
xor bl, bl
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 047Ch]
add esp, 4
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
je short loc_72c80b
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 047Ch]
add esp, 4
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0FEh
jne short loc_72c80b
mov bl, 1
loc_72c80b:
mov ax, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
db 066h,03Dh,01h,00h ; cmp ax, 1
je short loc_72c858
db 066h,03Dh,03h,00h ; cmp ax, 3
je short loc_72c858
db 066h,03Dh,0Eh,00h ; cmp ax, 0xe
je short loc_72c858
db 066h,03Dh,05h,00h ; cmp ax, 5
je short loc_72c858
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
je short loc_72c858
db 066h,03Dh,012h,00h ; cmp ax, 0x12
je short loc_72c858
test ax, ax
je short loc_72c858
db 066h,03Dh,02h,00h ; cmp ax, 2
je short loc_72c858
db 066h,03Dh,0Dh,00h ; cmp ax, 0xd
je short loc_72c858
db 066h,03Dh,06h,00h ; cmp ax, 6
je short loc_72c858
db 066h,03Dh,0Bh,00h ; cmp ax, 0xb
je short loc_72c858
db 066h,03Dh,011h,00h ; cmp ax, 0x11
jne short loc_72c881
loc_72c858:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne short loc_72c881
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
test al, al
jne short loc_72c881
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 7
jne short loc_72c881
test bl, bl
je short loc_72c881
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
loc_72c881:
call near ptr _ZN8CWeather18UpdateInTunnelnessEv
pop esi
mov ecx, offset unk_c81360
pop ebx
add esp, 0Ch
jmp near ptr _ZN21CAEWeatherAudioEntity7ServiceEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
