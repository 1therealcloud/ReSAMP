.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _Z14DefinedState2dv:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z18RsCameraShowRasterP8RwCamera:near
extern _Z19RwCameraBeginUpdateP8RwCamera:near
extern _ZN14CLoadingScreen11m_FadeAlphaE:byte
extern _ZN14CLoadingScreen12RenderSplashEv:near
extern _ZN14CLoadingScreen16RenderLoadingBarEv:near
extern _ZN14CLoadingScreen21m_currDisplayedSplashE:byte
extern _ZN14CLoadingScreen9m_bFadingE:byte
public _ZN14CLoadingScreen17DisplayNextSplashEv
public loc_590525
public loc_59052b
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen17DisplayNextSplashEv:
cmp dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE], 6
je short loc_59052b
mov al, byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE]
test al, al
jne short loc_59052b
mov eax, dword ptr ds:[Camera]
push eax
mov byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE], 0FFh
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je short loc_590525
call near ptr _Z14DefinedState2dv
call near ptr _ZN14CLoadingScreen12RenderSplashEv
call near ptr _ZN14CLoadingScreen16RenderLoadingBarEv
mov ecx, dword ptr ds:[Camera]
push ecx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z18RsCameraShowRasterP8RwCamera
add esp, 8
loc_590525:
inc dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
loc_59052b:
ret
db 090h,090h,090h,090h
.text ends
end
