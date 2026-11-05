.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager13PauseManuallyEh:near
extern _ZN15CAESoundManager5ResetEv:near
extern _ZN15CAESoundManager7ServiceEv:near
extern _ZN20CAEScriptAudioEntity5ResetEv:near
extern _ZN21CAEWeatherAudioEntity11StaticResetEv:near
extern _ZN22CAEFrontendAudioEntity13AddAudioEventEiff:near
extern _ZN22CAEFrontendAudioEntity5ResetEv:near
extern _ZN23CAECollisionAudioEntity5ResetEv:near
extern _ZN23CAEPedSpeechAudioEntity5ResetEv:near
public _ZN12CAudioEngine17ResetSoundEffectsEv
.text segment byte public use32 'CODE'
_ZN12CAudioEngine17ResetSoundEffectsEv:
push esi
mov esi, ecx
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager7ServiceEv
lea ecx, [esi + 04BCh]
call near ptr _ZN23CAECollisionAudioEntity5ResetEv
push 03F800000h
push 0
lea edi, [esi + 0B4h]
push 024h
mov ecx, edi
call near ptr _ZN22CAEFrontendAudioEntity13AddAudioEventEiff
push 03F800000h
push 0
push 023h
mov ecx, edi
call near ptr _ZN22CAEFrontendAudioEntity13AddAudioEventEiff
mov ecx, edi
call near ptr _ZN22CAEFrontendAudioEntity5ResetEv
lea ecx, [esi + 02A0h]
call near ptr _ZN20CAEScriptAudioEntity5ResetEv
call near ptr _ZN21CAEWeatherAudioEntity11StaticResetEv
call near ptr _ZN23CAEPedSpeechAudioEntity5ResetEv
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager5ResetEv
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager7ServiceEv
push 1
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager13PauseManuallyEh
pop edi
pop esi
ret
db 090h,090h
.text ends
end
