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
extern _ZN14CLoadingScreen11m_FadeAlphaE:byte
extern _ZN14CLoadingScreen12RenderSplashEv:near
extern _ZN14CLoadingScreen16RenderLoadingBarEv:near
extern _ZN14CLoadingScreen21m_currDisplayedSplashE:byte
extern _ZN14CLoadingScreen28m_bFadeInNextSplashFromBlackE:byte
extern _ZN14CLoadingScreen9m_bFadingE:byte
extern __ftol2:near
extern unk_858c54:byte
extern unk_858c80:byte
public _ZN14CLoadingScreen15DoPCTitleFadeInEv
public loc_590880
public loc_590892
public loc_5908e6
public loc_5908eb
public loc_590905
public loc_59095c
public loc_590961
public loc_59097b
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen15DoPCTitleFadeInEv:
push ecx
push esi
mov byte ptr ds:[_ZN14CLoadingScreen28m_bFadeInNextSplashFromBlackE], 1
mov dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE], 0
mov byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE], 1
xor esi, esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_590880:
test esi, esi
mov dword ptr [esp + 4], esi
fild dword ptr [esp + 4]
jge short loc_590892
fadd dword ptr ds:[unk_858c54]
loc_590892:
fmul dword ptr ds:[unk_858c80]
call near ptr __ftol2
mov byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE], al
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je short loc_590905
call near ptr _Z14DefinedState2dv
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
add esp, 8
call near ptr _ZN14CLoadingScreen12RenderSplashEv
mov eax, dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
test eax, eax
jle short loc_5908eb
mov cl, byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE]
test cl, cl
je short loc_5908e6
cmp eax, 1
je short loc_5908eb
loc_5908e6:
call near ptr _ZN14CLoadingScreen16RenderLoadingBarEv
loc_5908eb:
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z18RsCameraShowRasterP8RwCamera
add esp, 8
loc_590905:
inc esi
cmp esi, 032h
jb near ptr loc_590880
mov ecx, dword ptr ds:[Camera]
push ecx
mov byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE], 0FFh
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
pop esi
je short loc_59097b
call near ptr _Z14DefinedState2dv
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
add esp, 8
call near ptr _ZN14CLoadingScreen12RenderSplashEv
mov eax, dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
test eax, eax
jle short loc_590961
mov cl, byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE]
test cl, cl
je short loc_59095c
cmp eax, 1
je short loc_590961
loc_59095c:
call near ptr _ZN14CLoadingScreen16RenderLoadingBarEv
loc_590961:
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov ecx, dword ptr ds:[Camera]
push ecx
call near ptr _Z18RsCameraShowRasterP8RwCamera
add esp, 8
loc_59097b:
mov byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE], 0
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
