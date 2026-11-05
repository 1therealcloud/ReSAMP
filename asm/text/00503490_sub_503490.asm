.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh:near
public sub_503490
.text segment byte public use32 'CODE'
sub_503490:
push esi
mov esi, ecx
push 1
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh
xor eax, eax
mov dword ptr [esi + 084h], eax
mov dword ptr [esi + 088h], eax
mov dword ptr [esi + 08Ch], eax
mov dword ptr [esi + 09Ch], eax
mov byte ptr [esi + 07Eh], al
mov dword ptr [esi + 090h], eax
mov byte ptr [esi + 07Ch], al
mov byte ptr [esi + 07Dh], al
mov dword ptr [esi + 094h], eax
mov dword ptr [esi + 098h], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
