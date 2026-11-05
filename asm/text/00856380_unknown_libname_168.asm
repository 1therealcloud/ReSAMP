.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEWeatherAudioEntity13m_sRainSoundLE:byte
extern _ZN22CAETwinLoopSoundEntityD2Ev:near
public unknown_libname_168
.text segment byte public use32 'CODE'
unknown_libname_168:
mov ecx, offset _ZN21CAEWeatherAudioEntity13m_sRainSoundLE
jmp near ptr _ZN22CAETwinLoopSoundEntityD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
