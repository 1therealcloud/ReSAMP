.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _RwEngineInstance:byte
extern _Z14DefinedState2dv:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z18RsCameraShowRasterP8RwCamera:near
extern _Z19RwCameraBeginUpdateP8RwCamera:near
extern _ZN14CLoadingScreen12RenderSplashEv:near
extern _ZN14CLoadingScreen16RenderLoadingBarEv:near
extern _ZN14CLoadingScreen21m_currDisplayedSplashE:byte
extern _ZN14CLoadingScreen9m_bFadingE:byte
public _ZN14CLoadingScreen15DisplayPCScreenEv
public loc_5905b4
public loc_5905b9
public loc_5905d3
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen15DisplayPCScreenEv:
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je short loc_5905d3
call near ptr _Z14DefinedState2dv
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
add esp, 8
call near ptr _ZN14CLoadingScreen12RenderSplashEv
mov eax, dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
test eax, eax
jle short loc_5905b9
mov cl, byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE]
test cl, cl
je short loc_5905b4
cmp eax, 1
je short loc_5905b9
loc_5905b4:
call near ptr _ZN14CLoadingScreen16RenderLoadingBarEv
loc_5905b9:
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z18RsCameraShowRasterP8RwCamera
add esp, 8
loc_5905d3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
