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
public _ZN14CLoadingScreen16DoPCTitleFadeOutEv
public loc_5909b0
public loc_5909fb
public loc_590a00
public loc_590a1a
public loc_590a22
public loc_590a34
public loc_590a89
public loc_590a8e
public loc_590aa8
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen16DoPCTitleFadeOutEv:
push ecx
push esi
mov byte ptr ds:[_ZN14CLoadingScreen28m_bFadeInNextSplashFromBlackE], 1
mov dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE], 0
mov byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE], 1
mov esi, 0C8h
nop
loc_5909b0:
mov eax, dword ptr ds:[Camera]
push eax
mov byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE], 0FFh
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je short loc_590a1a
call near ptr _Z14DefinedState2dv
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
add esp, 8
call near ptr _ZN14CLoadingScreen12RenderSplashEv
mov eax, dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
test eax, eax
jle short loc_590a00
mov cl, byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE]
test cl, cl
je short loc_5909fb
cmp eax, 1
je short loc_590a00
loc_5909fb:
call near ptr _ZN14CLoadingScreen16RenderLoadingBarEv
loc_590a00:
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z18RsCameraShowRasterP8RwCamera
add esp, 8
loc_590a1a:
dec esi
jne short loc_5909b0
mov esi, 032h
loc_590a22:
test esi, esi
mov dword ptr [esp + 4], esi
fild dword ptr [esp + 4]
jge short loc_590a34
fadd dword ptr ds:[unk_858c54]
loc_590a34:
fmul dword ptr ds:[unk_858c80]
call near ptr __ftol2
mov ecx, dword ptr ds:[Camera]
push ecx
mov byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE], al
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je short loc_590aa8
call near ptr _Z14DefinedState2dv
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
add esp, 8
call near ptr _ZN14CLoadingScreen12RenderSplashEv
mov eax, dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
test eax, eax
jle short loc_590a8e
mov cl, byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE]
test cl, cl
je short loc_590a89
cmp eax, 1
je short loc_590a8e
loc_590a89:
call near ptr _ZN14CLoadingScreen16RenderLoadingBarEv
loc_590a8e:
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov ecx, dword ptr ds:[Camera]
push ecx
call near ptr _Z18RsCameraShowRasterP8RwCamera
add esp, 8
loc_590aa8:
dec esi
jne near ptr loc_590a22
mov byte ptr ds:[_ZN14CLoadingScreen28m_bFadeInNextSplashFromBlackE], 1
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
