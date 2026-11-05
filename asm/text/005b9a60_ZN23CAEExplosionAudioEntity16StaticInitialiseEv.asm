.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
public _ZN23CAEExplosionAudioEntity16StaticInitialiseEv
.text segment byte public use32 'CODE'
_ZN23CAEExplosionAudioEntity16StaticInitialiseEv:
push 4
push 034h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
ret
db 090h
.text ends
end
