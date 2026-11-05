.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10C3dMarkers6UpdateEv:near
extern _ZN12CCheckpoints6UpdateEv:near
extern _ZN13CBrightLights13aBrightLightsE:byte
extern _ZN13CBulletTraces6UpdateEv:near
extern _ZN18CMotionBlurStreaks8aStreaksE:byte
extern _ZN27CRegisteredMotionBlurStreak6UpdateEv:near
public _ZN10CSpecialFX6UpdateEv
public loc_726aa6
public loc_726ab2
.text segment byte public use32 'CODE'
_ZN10CSpecialFX6UpdateEv:
push esi
mov esi, offset _ZN18CMotionBlurStreaks8aStreaksE
loc_726aa6:
cmp dword ptr [esi], 0
je short loc_726ab2
mov ecx, esi
call near ptr _ZN27CRegisteredMotionBlurStreak6UpdateEv
loc_726ab2:
add esi, 054h
cmp esi, offset _ZN13CBrightLights13aBrightLightsE
jl short loc_726aa6
call near ptr _ZN13CBulletTraces6UpdateEv
call near ptr _ZN12CCheckpoints6UpdateEv
pop esi
jmp near ptr _ZN10C3dMarkers6UpdateEv
db 090h,090h,090h
.text ends
end
