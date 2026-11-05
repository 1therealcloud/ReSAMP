.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh:near
public _ZN18CAEDoorAudioEntity5ResetEv
.text segment byte public use32 'CODE'
_ZN18CAEDoorAudioEntity5ResetEv:
xor eax, eax
push 1
mov dword ptr [ecx + 07Ch], eax
mov dword ptr [ecx + 080h], eax
push ecx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
