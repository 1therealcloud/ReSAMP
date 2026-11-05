.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _85F438__constructor:near
extern _ZN21CAEWeatherAudioEntity13m_sRainSoundLE:byte
extern _atexit:near
extern unknown_libname_168:near
public sub_84d4d0
.text segment byte public use32 'CODE'
sub_84d4d0:
mov ecx, offset _ZN21CAEWeatherAudioEntity13m_sRainSoundLE
call near ptr _85F438__constructor
push offset unknown_libname_168
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
