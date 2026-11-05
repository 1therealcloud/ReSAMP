.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh:near
extern _ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE:byte
extern _ZN21CAEVehicleAudioEntity31s_pVehicleAudioSettingsForRadioE:byte
public _ZN21CAEVehicleAudioEntity22TurnOffRadioForVehicleEv
public loc_4f5b76
public loc_4f5b88
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity22TurnOffRadioForVehicleEv:
movsx eax, byte ptr [ecx + 09Bh]
push esi
xor esi, esi
sub eax, esi
je short loc_4f5b76
sub eax, 2
je short loc_4f5b76
dec eax
jne short loc_4f5b88
loc_4f5b76:
add ecx, 080h
push esi
push ecx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh
loc_4f5b88:
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE], esi
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity31s_pVehicleAudioSettingsForRadioE], esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
