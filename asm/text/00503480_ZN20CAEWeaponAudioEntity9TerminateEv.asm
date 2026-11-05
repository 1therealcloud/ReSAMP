.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh:near
public _ZN20CAEWeaponAudioEntity9TerminateEv
.text segment byte public use32 'CODE'
_ZN20CAEWeaponAudioEntity9TerminateEv:
push 1
push ecx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh
ret
db 090h,090h
.text ends
end
