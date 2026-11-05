.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh:near
extern _ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE:byte
extern _ZN21CAEVehicleAudioEntity31s_pVehicleAudioSettingsForRadioE:byte
public sub_4f5ba0
public loc_4f5bc5
public loc_4f5bd8
public loc_4f5bec
.text segment byte public use32 'CODE'
sub_4f5ba0:
mov al, byte ptr [ecx + 0A5h]
test al, al
mov byte ptr [ecx + 0A7h], 1
je short loc_4f5bec
movsx eax, byte ptr [ecx + 09Bh]
sub eax, 0
je short loc_4f5bc5
sub eax, 2
je short loc_4f5bc5
dec eax
jne short loc_4f5bd8
loc_4f5bc5:
add ecx, 080h
push 0
push ecx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh
loc_4f5bd8:
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE], 0
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity31s_pVehicleAudioSettingsForRadioE], 0
loc_4f5bec:
ret
db 090h,090h,090h
.text ends
end
