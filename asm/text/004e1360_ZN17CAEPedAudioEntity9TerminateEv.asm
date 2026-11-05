.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh:near
extern _ZN17CAEPedAudioEntity16StopJetPackSoundEv:near
extern _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv:near
public _ZN17CAEPedAudioEntity9TerminateEv
public loc_4e1399
.text segment byte public use32 'CODE'
_ZN17CAEPedAudioEntity9TerminateEv:
push esi
mov esi, ecx
mov byte ptr [esi + 07Ch], 0
mov dword ptr [esi + 094h], 0
call near ptr _ZN17CAEPedAudioEntity16StopJetPackSoundEv
push 1
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh
cmp word ptr [esi + 0130h], 0
je short loc_4e1399
lea ecx, [esi + 0A8h]
pop esi
jmp near ptr _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv
loc_4e1399:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
