.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CBrightLights13aBrightLightsE:byte
extern _ZN18CMotionBlurStreaks8aStreaksE:byte
extern _ZN27CRegisteredMotionBlurStreak6UpdateEv:near
public _ZN18CMotionBlurStreaks6UpdateEv
public loc_7240c6
public loc_7240d2
.text segment byte public use32 'CODE'
_ZN18CMotionBlurStreaks6UpdateEv:
push esi
mov esi, offset _ZN18CMotionBlurStreaks8aStreaksE
loc_7240c6:
cmp dword ptr [esi], 0
je short loc_7240d2
mov ecx, esi
call near ptr _ZN27CRegisteredMotionBlurStreak6UpdateEv
loc_7240d2:
add esi, 054h
cmp esi, offset _ZN13CBrightLights13aBrightLightsE
jl short loc_7240c6
pop esi
ret
db 090h
.text ends
end
