.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AudioEngine:byte
extern _ZN12CAudioEngine19IsLoadingTuneActiveEv:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
public _ZN20CAEWeaponAudioEntity10InitialiseEv
public loc_50347a
.text segment byte public use32 'CODE'
_ZN20CAEWeaponAudioEntity10InitialiseEv:
mov byte ptr [ecx + 07Fh], 3
mov byte ptr [ecx + 080h], 4
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne short loc_50347a
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
loc_50347a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
