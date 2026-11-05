.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity:near
public _ZN22CAEFrontendAudioEntity19IsLoadingTuneActiveEv
.text segment byte public use32 'CODE'
_ZN22CAEFrontendAudioEntity19IsLoadingTuneActiveEv:
push ecx
push 032h
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
ret
db 090h,090h
.text ends
end
