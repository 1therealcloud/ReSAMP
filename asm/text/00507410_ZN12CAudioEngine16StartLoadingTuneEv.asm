.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager7ServiceEv:near
extern _ZN22CAEFrontendAudioEntity13AddAudioEventEiff:near
public _ZN12CAudioEngine16StartLoadingTuneEv
.text segment byte public use32 'CODE'
_ZN12CAudioEngine16StartLoadingTuneEv:
push 03F800000h
push 0
push 032h
add ecx, 0B4h
call near ptr _ZN22CAEFrontendAudioEntity13AddAudioEventEiff
mov ecx, offset AESoundManager
jmp near ptr _ZN15CAESoundManager7ServiceEv
db 090h,090h
.text ends
end
