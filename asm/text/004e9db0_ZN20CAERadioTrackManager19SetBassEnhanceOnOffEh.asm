.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware14SetBassSettingEaf:near
public _ZN20CAERadioTrackManager19SetBassEnhanceOnOffEh
public loc_4e9dfa
public loc_4e9e0b
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager19SetBassEnhanceOnOffEh:
push ecx
cmp dword ptr [ecx + 068h], 2
mov dl, byte ptr [esp + 8]
mov byte ptr [ecx + 4], dl
jne short loc_4e9e0b
test dl, dl
fld dword ptr [ecx + 0ECh]
mov al, byte ptr [ecx + 0EAh]
fst dword ptr [esp + 8]
fstp dword ptr [ecx + 0B0h]
db 088h,044h,024h,00h ; mov byte ptr [esp], al
mov byte ptr [ecx + 0AEh], al
je short loc_4e9dfa
mov eax, dword ptr [esp + 8]
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push eax
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware14SetBassSettingEaf
pop ecx
ret 4
loc_4e9dfa:
mov edx, dword ptr [esp + 8]
push edx
push 0
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware14SetBassSettingEaf
loc_4e9e0b:
pop ecx
ret 4
db 090h
.text ends
end
