.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern FrontEndMenuManager:byte
extern TheCamera:byte
extern _MessageLoop:near
extern _ZN10CCollision25SortOutCollisionAfterLoadEv:near
extern _ZN10CStreaming18RemoveBigBuildingsEv:near
extern _ZN10CTimeCycle14InitForRestartEv:near
extern _ZN12CAudioEngine17ResetSoundEffectsEv:near
extern _ZN12CAudioEngine19SetBassEnhanceOnOffEh:near
extern _ZN12CAudioEngine20SetMusicMasterVolumeEa:near
extern _ZN12CAudioEngine22SetEffectsMasterVolumeEa:near
extern _ZN12CAudioEngine23SetRadioAutoRetuneOnOffEh:near
extern _ZN12CAudioEngine24InitialiseRadioStationIDEa:near
extern _ZN12CAudioEngine7RestartEv:near
extern _ZN12CMenuManager13MessageScreenEPcbb:near
extern _ZN14CWeaponEffects4InitEv:near
extern _ZN19CGenericGameStorage11GenericLoadERb:near
extern _ZN19CGenericGameStorage19RestoreForStartLoadEv:near
extern _ZN19CGenericGameStorage28InitRadioStationPositionListEv:near
extern _ZN5CGame16bMissionPackGameE:byte
extern _ZN5CGame18ShutDownForRestartEv:near
extern _ZN5CGame25ReInitGameObjectVariablesEv:near
extern _ZN5CGame9currLevelE:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CPlane29InitPlaneGenerationAndRemovalEv:near
extern _ZN6CTimer10InitialiseEv:near
extern _ZN6CTimer4StopEv:near
extern _ZN6CTimer6UpdateEv:near
extern _ZN6CTrain10InitTrainsEv:near
extern _ZN7CCamera13SetFadeColourEhhh:near
extern aFed_lfl:byte
extern aFeld_wr:byte
extern aFes_loc:byte
extern dummy_730AC0:near
extern unk_ba6795:byte
extern unk_ba6797:byte
extern unk_ba6798:byte
extern unk_ba6799:byte
extern unk_ba679a:byte
extern unk_ba67a8:byte
extern unk_c0b038:byte
public _ZN5CGame24InitialiseWhenRestartingEv
public loc_53c6db
public loc_53c71e
public loc_53c724
public loc_53c73e
public loc_53c743
public loc_53c784
.text segment byte public use32 'CODE'
_ZN5CGame24InitialiseWhenRestartingEv:
sub esp, 8
push ebx
push 0FFh
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 018h]
call near ptr _ZN5CRGBAC2Ehhhh
call near ptr _ZN6CTimer10InitialiseEv
mov al, byte ptr ds:[unk_ba67a8]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
mov dword ptr ds:[unk_c0b038], ebx
je short loc_53c6db
push ebx
push 1
push offset aFeld_wr
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager13MessageScreenEPcbb
cmp byte ptr ds:[unk_ba67a8], bl
je short loc_53c6db
call near ptr _ZN19CGenericGameStorage19RestoreForStartLoadEv
call near ptr _ZN10CStreaming18RemoveBigBuildingsEv
loc_53c6db:
call near ptr _ZN5CGame25ReInitGameObjectVariablesEv
call near ptr _ZN10CTimeCycle14InitForRestartEv
call near ptr _ZN14CWeaponEffects4InitEv
call near ptr _ZN6CPlane29InitPlaneGenerationAndRemovalEv
cmp byte ptr ds:[unk_ba67a8], bl
je near ptr loc_53c784
mov byte ptr ds:[unk_ba67a8], bl
call near ptr _ZN19CGenericGameStorage28InitRadioStationPositionListEv
lea eax, [esp + 7]
push eax
call near ptr _ZN19CGenericGameStorage11GenericLoadERb
add esp, 4
test al, al
je short loc_53c71e
call near ptr _ZN6CTrain10InitTrainsEv
jmp short loc_53c784
loc_53c71e:
push esi
mov esi, 032h
loc_53c724:
call near ptr _MessageLoop
cmp byte ptr [esp + 0Bh], bl
push ebx
mov ecx, offset FrontEndMenuManager
push 1
je short loc_53c73e
push offset aFes_loc
jmp short loc_53c743
loc_53c73e:
push offset aFed_lfl
loc_53c743:
call near ptr _ZN12CMenuManager13MessageScreenEPcbb
dec esi
jne short loc_53c724
push ebx
push ebx
push ebx
mov ecx, offset TheCamera
call near ptr _ZN7CCamera13SetFadeColourEhhh
call near ptr _ZN5CGame18ShutDownForRestartEv
call near ptr _ZN6CTimer4StopEv
call near ptr _ZN6CTimer10InitialiseEv
mov byte ptr ds:[unk_ba67a8], bl
call near ptr _ZN5CGame25ReInitGameObjectVariablesEv
mov dword ptr ds:[_ZN5CGame9currLevelE], ebx
mov byte ptr ds:[_ZN5CGame16bMissionPackGameE], bl
call near ptr _ZN10CCollision25SortOutCollisionAfterLoadEv
pop esi
loc_53c784:
call near ptr _ZN6CTimer6UpdateEv
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine17ResetSoundEffectsEv
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine7RestartEv
xor ecx, ecx
mov cl, byte ptr ds:[unk_ba6798]
push ecx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine20SetMusicMasterVolumeEa
xor edx, edx
mov dl, byte ptr ds:[unk_ba6797]
mov ecx, offset AudioEngine
push edx
call near ptr _ZN12CAudioEngine22SetEffectsMasterVolumeEa
xor eax, eax
mov al, byte ptr ds:[unk_ba6799]
mov ecx, offset AudioEngine
push eax
call near ptr _ZN12CAudioEngine19SetBassEnhanceOnOffEh
xor ecx, ecx
mov cl, byte ptr ds:[unk_ba6795]
push ecx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine23SetRadioAutoRetuneOnOffEh
xor edx, edx
mov dl, byte ptr ds:[unk_ba679a]
mov ecx, offset AudioEngine
push edx
call near ptr _ZN12CAudioEngine24InitialiseRadioStationIDEa
push 1
call near ptr dummy_730AC0
add esp, 4
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
