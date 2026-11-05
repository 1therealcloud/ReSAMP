.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAmbienceTrackManager:byte
extern AEAudioHardware:byte
extern AERadioTrackManager:byte
extern AESoundManager:byte
extern CAECutsceneTrackManager:byte
extern _Z13FindPlayerPedi:near
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN15CAESoundManager7ServiceEv:near
extern _ZN16CAEAudioHardware16GetTrackPlayTimeEv:near
extern _ZN16CAEAudioHardware19GetChannelPlayTimesEsPs:near
extern _ZN16CAEAudioHardware26SetMusicFaderScalingFactorEf:near
extern _ZN16CAEAudioHardware28SetEffectsFaderScalingFactorEf:near
extern _ZN20CAERadioTrackManager10StartRadioEP21tVehicleAudioSettings:near
extern _ZN20CAERadioTrackManager20IsVehicleRadioActiveEv:near
extern _ZN20CAERadioTrackManager7ServiceEi:near
extern _ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv:near
extern _ZN22CAEFrontendAudioEntity13AddAudioEventEiff:near
extern _ZN23CAEAmbienceTrackManager7ServiceEi:near
extern _ZN23CAECutsceneTrackManager7ServiceEi:near
extern _ZN26CAEGlobalWeaponAudioEntity21ServiceAmbientGunFireEv:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern dummy_4D95B0:near
extern sub_4da2c0:near
extern sub_4e3710:near
extern sub_4e7630:near
extern sub_4ec900:near
public _ZN12CAudioEngine7ServiceEv
public loc_50778c
public loc_5077bb
public loc_5077e9
public loc_507823
public loc_507852
public loc_507875
public loc_50787a
.text segment byte public use32 'CODE'
_ZN12CAudioEngine7ServiceEv:
push esi
push edi
mov esi, ecx
push 03F800000h
push 0
lea edi, [esi + 0B4h]
push 01Fh
mov ecx, edi
call near ptr _ZN22CAEFrontendAudioEntity13AddAudioEventEiff
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_50778c
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_50778c
push 03F800000h
push 0
push 024h
mov ecx, edi
call near ptr _ZN22CAEFrontendAudioEntity13AddAudioEventEiff
loc_50778c:
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware16GetTrackPlayTimeEv
mov edi, eax
xor eax, eax
mov ax, word ptr [esi + 4]
push 0
mov ecx, offset AEAudioHardware
push eax
call near ptr _ZN16CAEAudioHardware19GetChannelPlayTimesEsPs
cmp byte ptr [esi], 0
je short loc_5077bb
cmp edi, -4
jne short loc_5077bb
mov byte ptr [esi + 1], 1
jmp short loc_5077e9
loc_5077bb:
mov al, byte ptr [esi + 1]
test al, al
je short loc_5077e9
cmp edi, -6
jne short loc_5077e9
mov ecx, offset AERadioTrackManager
mov byte ptr [esi + 1], 0
call near ptr _ZN20CAERadioTrackManager20IsVehicleRadioActiveEv
test al, al
je short loc_5077e9
call near ptr _ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv
push eax
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager10StartRadioEP21tVehicleAudioSettings
loc_5077e9:
push edi
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager7ServiceEi
push edi
mov ecx, offset AEAmbienceTrackManager
call near ptr _ZN23CAEAmbienceTrackManager7ServiceEi
push edi
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager7ServiceEi
push 0
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_507823
mov ecx, dword ptr [esi + 01E34h]
call near ptr _ZN26CAEGlobalWeaponAudioEntity21ServiceAmbientGunFireEv
loc_507823:
lea ecx, [esi + 04BCh]
call near ptr sub_4da2c0
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_507852
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_507852
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
test al, al
mov ecx, offset AEAudioHardware
je short loc_507875
push 0
jmp short loc_50787a
loc_507852:
push 03F800000h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware26SetMusicFaderScalingFactorEf
push 03F800000h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware28SetEffectsFaderScalingFactorEf
mov ecx, offset AEAudioHardware
loc_507875:
push 03F800000h
loc_50787a:
call near ptr dummy_4D95B0
lea ecx, [esi + 02A0h]
call near ptr sub_4ec900
call near ptr sub_4e3710
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager7ServiceEv
pop edi
pop esi
jmp near ptr sub_4e7630
.text ends
end
