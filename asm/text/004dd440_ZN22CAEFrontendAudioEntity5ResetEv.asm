.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager43CancelSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity:near
public _ZN22CAEFrontendAudioEntity5ResetEv
.text segment byte public use32 'CODE'
_ZN22CAEFrontendAudioEntity5ResetEv:
xor eax, eax
push ecx
mov dword ptr [ecx + 084h], eax
mov dword ptr [ecx + 088h], eax
mov dword ptr [ecx + 08Ch], eax
mov word ptr [ecx + 080h], ax
mov word ptr [ecx + 07Eh], 0FFFFh
push 02Fh
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager43CancelSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
ret
db 090h
.text ends
end
