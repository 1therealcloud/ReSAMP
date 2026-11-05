.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh:near
public _ZN18CAEFireAudioEntity9TerminateEv
.text segment byte public use32 'CODE'
_ZN18CAEFireAudioEntity9TerminateEv:
push esi
mov esi, ecx
push 1
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh
mov dword ptr [esi + 084h], 0
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
