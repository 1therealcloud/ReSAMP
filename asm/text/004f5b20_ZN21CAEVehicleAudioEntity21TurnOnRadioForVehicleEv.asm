.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine10StartRadioEP21tVehicleAudioSettings:near
extern _ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE:byte
extern _ZN21CAEVehicleAudioEntity31s_pVehicleAudioSettingsForRadioE:byte
public _ZN21CAEVehicleAudioEntity21TurnOnRadioForVehicleEv
public loc_4f5b4f
public loc_4f5b5a
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity21TurnOnRadioForVehicleEv:
mov eax, dword ptr [ecx + 4]
mov edx, dword ptr [eax + 0460h]
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE], edx
lea edx, [ecx + 080h]
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity31s_pVehicleAudioSettingsForRadioE], edx
movsx eax, byte ptr [ecx + 09Bh]
sub eax, 0
je short loc_4f5b4f
sub eax, 2
je short loc_4f5b4f
dec eax
jne short loc_4f5b5a
loc_4f5b4f:
mov ecx, offset AudioEngine
push edx
call near ptr _ZN12CAudioEngine10StartRadioEP21tVehicleAudioSettings
loc_4f5b5a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
