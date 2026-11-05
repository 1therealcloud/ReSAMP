.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
public _ZN17CAEPedAudioEntity16StaticInitialiseEv
.text segment byte public use32 'CODE'
_ZN17CAEPedAudioEntity16StaticInitialiseEv:
push 029h
push 0
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
push 020h
push 080h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
ret
.text ends
end
