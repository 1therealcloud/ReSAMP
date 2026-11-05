.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware14SetBassSettingEaf:near
public _ZN20CAERadioTrackManager14SetBassSettingEaf
public loc_4e8328
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager14SetBassSettingEaf:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 0B0h], edx
mov dword ptr [ecx + 0ECh], edx
mov dl, byte ptr [ecx + 4]
test dl, dl
mov byte ptr [ecx + 0AEh], al
mov byte ptr [ecx + 0EAh], al
mov ecx, offset AEAudioHardware
mov dword ptr [esp + 4], eax
jne short loc_4e8328
mov dword ptr [esp + 4], 0
loc_4e8328:
jmp near ptr _ZN16CAEAudioHardware14SetBassSettingEaf
db 090h,090h,090h
.text ends
end
