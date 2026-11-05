.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv:near
public _ZN20CAERadioTrackManager20IsVehicleRadioActiveEv
public loc_4e9818
public loc_4e981b
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager20IsVehicleRadioActiveEv:
call near ptr _ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv
test eax, eax
je short loc_4e981b
mov al, byte ptr [eax + 01Bh]
test al, al
je short loc_4e9818
cmp al, 3
je short loc_4e9818
cmp al, 2
jne short loc_4e981b
loc_4e9818:
mov al, 1
ret
loc_4e981b:
xor al, al
ret
db 090h,090h
.text ends
end
