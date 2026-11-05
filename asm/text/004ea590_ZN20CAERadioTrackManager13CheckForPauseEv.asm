.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AudioEngine:byte
extern _ZN12CAudioEngine21IsAmbienceRadioActiveEv:near
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN16CAEAudioHardware32SetChannelFrequencyScalingFactorEstf:near
extern _ZN20CAERadioTrackManager9StopRadioEP21tVehicleAudioSettingsh:near
extern _ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
public _ZN20CAERadioTrackManager13CheckForPauseEv
public loc_4ea5be
public loc_4ea5f1
public loc_4ea5ff
public loc_4ea616
public loc_4ea61a
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager13CheckForPauseEv:
push ecx
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
push esi
mov esi, ecx
jne short loc_4ea5ff
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_4ea5ff
call near ptr _ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv
test eax, eax
je short loc_4ea5be
mov al, byte ptr [eax + 01Bh]
test al, al
je short loc_4ea5f1
cmp al, 3
je short loc_4ea5f1
cmp al, 2
je short loc_4ea5f1
loc_4ea5be:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine21IsAmbienceRadioActiveEv
test al, al
jne short loc_4ea5f1
push 0
push 0
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager9StopRadioEP21tVehicleAudioSettingsh
push 03F800000h
push 0
push 023h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov byte ptr [esi + 5], 0
pop esi
pop ecx
ret
loc_4ea5f1:
mov dword ptr [esp + 4], 03F800000h
mov byte ptr [esi + 5], 0
jmp short loc_4ea61a
loc_4ea5ff:
mov al, byte ptr [esi + 3]
test al, al
mov dword ptr [esp + 4], 03F800000h
jne short loc_4ea616
mov dword ptr [esp + 4], 0
loc_4ea616:
mov byte ptr [esi + 5], 1
loc_4ea61a:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
mov cx, word ptr [esi + 064h]
push eax
push 0
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware32SetChannelFrequencyScalingFactorEstf
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
