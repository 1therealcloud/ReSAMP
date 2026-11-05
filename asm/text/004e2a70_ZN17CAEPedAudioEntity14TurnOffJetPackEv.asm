.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CAEPedAudioEntity16StopJetPackSoundEv:near
public _ZN17CAEPedAudioEntity14TurnOffJetPackEv
.text segment byte public use32 'CODE'
_ZN17CAEPedAudioEntity14TurnOffJetPackEv:
push esi
mov esi, ecx
call near ptr _ZN17CAEPedAudioEntity16StopJetPackSoundEv
mov byte ptr [esi + 098h], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
