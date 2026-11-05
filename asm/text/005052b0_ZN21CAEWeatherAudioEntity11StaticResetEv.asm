.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEWeatherAudioEntity13m_sRainSoundLE:byte
extern _ZN21CAEWeatherAudioEntity13m_sRainSoundRE:byte
extern _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv:near
extern unk_8cc30c:byte
extern unk_b6bba0:byte
extern unk_b6bc48:byte
public _ZN21CAEWeatherAudioEntity11StaticResetEv
public loc_5052ce
public loc_5052e2
.text segment byte public use32 'CODE'
_ZN21CAEWeatherAudioEntity11StaticResetEv:
cmp word ptr ds:[unk_b6bba0], 0
mov dword ptr ds:[unk_8cc30c], 0C2C80000h
je short loc_5052ce
mov ecx, offset _ZN21CAEWeatherAudioEntity13m_sRainSoundLE
call near ptr _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv
loc_5052ce:
cmp word ptr ds:[unk_b6bc48], 0
je short loc_5052e2
mov ecx, offset _ZN21CAEWeatherAudioEntity13m_sRainSoundRE
jmp near ptr _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv
loc_5052e2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
