.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern Camera:byte
extern FrontEndMenuManager:byte
extern RenderFontBuffer:near
extern _Z10CameraSizeP8RwCameraP6RwRectff:near
extern _Z12DefinedStatev:near
extern _Z13RwCameraClearP8RwCameraP6RwRGBAi:near
extern _Z16FlushObrsPrintfsv:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z18RsCameraShowRasterP8RwCamera:near
extern _Z19RsCameraBeginUpdateP8RwCamera:near
extern _Z19SecuromStateDisplayv:near
extern _Z6DoFadev:near
extern _ZN12CAudioEngine7ServiceEv:near
extern _ZN12CMenuManager12DrawFrontEndEv:near
extern _ZN12CMenuManager7ProcessEv:near
extern _ZN18CVisibilityPlugins19SetRenderWareCameraEP8RwCamera:near
extern _ZN4CHud13DrawAfterFadeEv:near
extern _ZN4CPad10UpdatePadsEv:near
extern _ZN5CDraw15ms_fAspectRatioE:byte
extern _ZN5CDraw20CalculateAspectRatioEv:near
extern _ZN5CDraw7ms_fFOVE:byte
extern _ZN5CFont12InitPerFrameEv:near
extern _ZN6CDebug22DebugDisplayTextBufferEv:near
extern _ZN6CTimer6UpdateEv:near
extern _ZN8CCredits13RenderCreditsEv:near
extern _ZN8CCredits13bCreditsGoingE:byte
extern _ZN9CMessages7DisplayEh:near
extern _ZN9CSprite2d12InitPerFrameEv:near
extern _ZN9CSprite2d16SetRecipNearClipEv:near
extern unk_8631d4:byte
extern unk_b72ca0:byte
extern unk_ba677b:byte
extern unk_ba67a4:byte
extern unk_c17050:byte
public _Z12FrontendIdlev
public loc_53e7a0
public loc_53e832
public loc_53e867
public loc_53e890
.text segment byte public use32 'CODE'
_Z12FrontendIdlev:
call near ptr _ZN5CDraw20CalculateAspectRatioEv
fstp st(0)
call near ptr _ZN6CTimer6UpdateEv
call near ptr _ZN9CSprite2d16SetRecipNearClipEv
call near ptr _ZN9CSprite2d12InitPerFrameEv
call near ptr _ZN5CFont12InitPerFrameEv
call near ptr _ZN4CPad10UpdatePadsEv
mov al, byte ptr ds:[unk_ba677b]
test al, al
je short loc_53e7a0
mov byte ptr ds:[unk_ba67a4], 1
loc_53e7a0:
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager7ProcessEv
mov eax, dword ptr ds:[unk_c17050]
test eax, eax
jne near ptr loc_53e890
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine7ServiceEv
fld dword ptr ds:[_ZN5CDraw7ms_fFOVE]
fmul dword ptr ds:[unk_8631d4]
mov eax, dword ptr ds:[_ZN5CDraw15ms_fAspectRatioE]
push eax
push ecx
fptan
mov ecx, dword ptr ds:[Camera]
fstp st(0)
fstp dword ptr [esp]
push 0
push ecx
call near ptr _Z10CameraSizeP8RwCameraP6RwRectff
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _ZN18CVisibilityPlugins19SetRenderWareCameraEP8RwCamera
mov eax, dword ptr ds:[Camera]
push 2
push offset unk_b72ca0
push eax
call near ptr _Z13RwCameraClearP8RwCameraP6RwRGBAi
mov ecx, dword ptr ds:[Camera]
push ecx
call near ptr _Z19RsCameraBeginUpdateP8RwCamera
add esp, 024h
test eax, eax
je short loc_53e890
call near ptr _Z12DefinedStatev
mov al, byte ptr ds:[unk_ba67a4]
test al, al
je short loc_53e832
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager12DrawFrontEndEv
loc_53e832:
call near ptr _Z19SecuromStateDisplayv
call near ptr _Z6DoFadev
call near ptr _ZN4CHud13DrawAfterFadeEv
push 0
call near ptr _ZN9CMessages7DisplayEh
add esp, 4
call near ptr RenderFontBuffer
mov al, byte ptr ds:[_ZN8CCredits13bCreditsGoingE]
test al, al
je short loc_53e867
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne short loc_53e867
call near ptr _ZN8CCredits13RenderCreditsEv
loc_53e867:
call near ptr RenderFontBuffer
call near ptr _ZN6CDebug22DebugDisplayTextBufferEv
call near ptr _Z16FlushObrsPrintfsv
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z18RsCameraShowRasterP8RwCamera
add esp, 8
loc_53e890:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
