.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CCamera__GetFadeStage:near
extern Camera:byte
extern FrontEndMenuManager:byte
extern RenderFontBuffer:near
extern Scene:byte
extern TheCamera:byte
extern _?lastTickTime:byte
extern _RwEngineInstance:byte
extern _Z10CameraSizeP8RwCameraP6RwRectff:near
extern _Z11RenderSceneb:near
extern _Z12DefinedStatev:near
extern _Z13Render2dStuffv:near
extern _Z13RenderEffectsv:near
extern _Z13RsMouseSetPosP5RwV2d:near
extern _Z13RwCameraClearP8RwCameraP6RwRGBAi:near
extern _Z16FlushObrsPrintfsv:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z18RsCameraShowRasterP8RwCamera:near
extern _Z19RsCameraBeginUpdateP8RwCamera:near
extern _Z23RwCameraSetFarClipPlaneP8RwCameraf:near
extern _Z28SetLightsWithTimeOfDayColourP7RpWorld:near
extern _Z29DoRWStuffStartOfFrame_Horizonsssssss:near
extern _Z6DoFadev:near
extern _ZN12CAudioEngine7ServiceEv:near
extern _ZN12CMenuManager12DrawFrontEndEv:near
extern _ZN12CPointLights9NumLightsE:byte
extern _ZN18CVisibilityPlugins18ms_weaponPedsForPCE:byte
extern _ZN18CVisibilityPlugins19SetRenderWareCameraEP8RwCamera:near
extern _ZN18CVisibilityPlugins21RenderWeaponPedsForPCEv:near
extern _ZN22CRealTimeShadowManager6UpdateEv:near
extern _ZN4CHud13DrawAfterFadeEv:near
extern _ZN5CDraw15ms_fAspectRatioE:byte
extern _ZN5CDraw20CalculateAspectRatioEv:near
extern _ZN5CDraw7ms_fFOVE:byte
extern _ZN5CFont12InitPerFrameEv:near
extern _ZN5CGame7ProcessEv:near
extern _ZN6CDebug22DebugDisplayTextBufferEv:near
extern _ZN6CTimer22GetCurrentTimeInCyclesEv:near
extern _ZN6CTimer23GetCyclesPerMillisecondEv:near
extern _ZN6CTimer6UpdateEv:near
extern _ZN6CWorld25ProcessPedsAfterPreRenderEv:near
extern _ZN7CCamera16RenderMotionBlurEv:near
extern _ZN7CCamera18SetMotionBlurAlphaEi:near
extern _ZN8CCredits13RenderCreditsEv:near
extern _ZN8CCredits13bCreditsGoingE:byte
extern _ZN8CMirrors16BeforeMainRenderEv:near
extern _ZN8CMirrors18RenderMirrorBufferEb:near
extern _ZN8CWeather14LightningFlashE:byte
extern _ZN9CMessages7DisplayEh:near
extern _ZN9CRenderer19ConstructRenderListEv:near
extern _ZN9CRenderer9PreRenderEv:near
extern _ZN9CSprite2d12InitPerFrameEv:near
extern fZero:byte
extern g_realTimeShadowMan:byte
extern sub_53e8d0:near
extern unk_858b8c:byte
extern unk_8631d4:byte
extern unk_b6f0b8:byte
extern unk_b6f16c:byte
extern unk_b72ca0:byte
extern unk_b7c4c4:byte
extern unk_b7c4c6:byte
extern unk_b7c4c8:byte
extern unk_b7c4ca:byte
extern unk_b7c4cc:byte
extern unk_b7c4ce:byte
extern unk_b7c4f0:byte
extern unk_b7c4f4:byte
extern unk_ba67a4:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _Z4IdlePv
public loc_53e930
public loc_53ea3f
public loc_53ea7d
public loc_53eae6
public loc_53eb08
public loc_53eb19
public loc_53eb7e
public loc_53eb91
public loc_53ebcd
public loc_53ebe4
public loc_53ec09
.text segment byte public use32 'CODE'
_Z4IdlePv:
sub esp, 8
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
call near ptr _ZN6CTimer23GetCyclesPerMillisecondEv
push esi
mov edi, edi
loc_53e930:
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
mov esi, eax
call near ptr _ZN6CTimer23GetCyclesPerMillisecondEv
mov ecx, eax
xor edx, edx
mov eax, esi
div ecx
sub eax, dword ptr ds:[_?lastTickTime]
cmp eax, 0Eh
jb short loc_53e930
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
mov esi, eax
call near ptr _ZN6CTimer23GetCyclesPerMillisecondEv
mov ecx, eax
xor edx, edx
mov eax, esi
div ecx
mov dword ptr ds:[_?lastTickTime], eax
call near ptr _ZN6CTimer6UpdateEv
call near ptr _ZN9CSprite2d12InitPerFrameEv
call near ptr _ZN5CFont12InitPerFrameEv
mov dword ptr ds:[_ZN12CPointLights9NumLightsE], 0
call near ptr _ZN5CGame7ProcessEv
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine7ServiceEv
mov edx, dword ptr ds:[Scene]
push edx
call near ptr _Z28SetLightsWithTimeOfDayColourP7RpWorld
mov eax, dword ptr [esp + 014h]
add esp, 4
test eax, eax
pop esi
je near ptr loc_53ec09
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne near ptr loc_53eb19
mov ecx, offset TheCamera
call near ptr CCamera__GetFadeStage
cmp eax, 2
je near ptr loc_53eb19
fild dword ptr ds:[unk_c17044]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 8]
call near ptr _Z13RsMouseSetPosP5RwV2d
add esp, 4
call near ptr _ZN9CRenderer19ConstructRenderListEv
call near ptr _ZN9CRenderer9PreRenderEv
call near ptr _ZN6CWorld25ProcessPedsAfterPreRenderEv
mov ecx, offset g_realTimeShadowMan
call near ptr _ZN22CRealTimeShadowManager6UpdateEv
call near ptr _ZN8CMirrors16BeforeMainRenderEv
mov al, byte ptr ds:[_ZN8CWeather14LightningFlashE]
test al, al
je short loc_53ea3f
mov eax, 0FFh
push eax
push eax
push eax
push eax
push eax
mov word ptr ds:[unk_b7c4ca], ax
mov word ptr ds:[unk_b7c4cc], ax
mov word ptr ds:[unk_b7c4ce], ax
push eax
jmp short loc_53ea7d
loc_53ea3f:
xor ecx, ecx
mov cx, word ptr ds:[unk_b7c4ce]
xor edx, edx
mov dx, word ptr ds:[unk_b7c4cc]
push 0FFh
xor eax, eax
mov ax, word ptr ds:[unk_b7c4ca]
push ecx
xor ecx, ecx
mov cx, word ptr ds:[unk_b7c4c8]
push edx
xor edx, edx
mov dx, word ptr ds:[unk_b7c4c6]
push eax
xor eax, eax
mov ax, word ptr ds:[unk_b7c4c4]
push ecx
push edx
loc_53ea7d:
push eax
call near ptr _Z29DoRWStuffStartOfFrame_Horizonsssssss
add esp, 01Ch
test al, al
je near ptr loc_53ec09
call near ptr _Z12DefinedStatev
mov ecx, dword ptr ds:[unk_b7c4f0]
mov edx, dword ptr ds:[Camera]
push ecx
push edx
call near ptr _Z23RwCameraSetFarClipPlaneP8RwCameraf
fld dword ptr ds:[unk_b7c4f4]
mov eax, dword ptr ds:[Camera]
add esp, 8
fstp dword ptr [eax + 088h]
call near ptr _ZN8CMirrors18RenderMirrorBufferEb
call near ptr _Z11RenderSceneb
call near ptr _ZN18CVisibilityPlugins21RenderWeaponPedsForPCEv
mov ecx, offset _ZN18CVisibilityPlugins18ms_weaponPedsForPCE
call near ptr sub_53e8d0
call near ptr _Z13RenderEffectsv
mov eax, dword ptr ds:[unk_b6f0b8]
test eax, eax
je short loc_53eae6
cmp eax, 2
jne short loc_53eb08
loc_53eae6:
fld dword ptr ds:[unk_b6f16c]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_53eb08
push 096h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera18SetMotionBlurAlphaEi
loc_53eb08:
mov ecx, offset TheCamera
call near ptr _ZN7CCamera16RenderMotionBlurEv
call near ptr _Z13Render2dStuffv
jmp short loc_53eb7e
loc_53eb19:
call near ptr _ZN5CDraw20CalculateAspectRatioEv
fstp st(0)
fld dword ptr ds:[_ZN5CDraw7ms_fFOVE]
mov ecx, dword ptr ds:[_ZN5CDraw15ms_fAspectRatioE]
fmul dword ptr ds:[unk_8631d4]
mov edx, dword ptr ds:[Camera]
push ecx
push ecx
fptan
fstp st(0)
fstp dword ptr [esp]
push 0
push edx
call near ptr _Z10CameraSizeP8RwCameraP6RwRectff
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _ZN18CVisibilityPlugins19SetRenderWareCameraEP8RwCamera
mov ecx, dword ptr ds:[Camera]
push 2
push offset unk_b72ca0
push ecx
call near ptr _Z13RwCameraClearP8RwCameraP6RwRGBAi
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z19RsCameraBeginUpdateP8RwCamera
add esp, 024h
test eax, eax
je near ptr loc_53ec09
loc_53eb7e:
mov al, byte ptr ds:[unk_ba67a4]
test al, al
je short loc_53eb91
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager12DrawFrontEndEv
loc_53eb91:
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [eax + 020h]
call near ptr _Z6DoFadev
call near ptr _ZN4CHud13DrawAfterFadeEv
push 0
call near ptr _ZN9CMessages7DisplayEh
add esp, 0Ch
call near ptr RenderFontBuffer
mov al, byte ptr ds:[_ZN8CCredits13bCreditsGoingE]
test al, al
je short loc_53ebe4
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne short loc_53ebcd
call near ptr _ZN8CCredits13RenderCreditsEv
loc_53ebcd:
mov al, byte ptr ds:[_ZN8CCredits13bCreditsGoingE]
test al, al
je short loc_53ebe4
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne short loc_53ebe4
call near ptr _ZN8CCredits13RenderCreditsEv
loc_53ebe4:
call near ptr _ZN6CDebug22DebugDisplayTextBufferEv
call near ptr _Z16FlushObrsPrintfsv
mov ecx, dword ptr ds:[Camera]
push ecx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z18RsCameraShowRasterP8RwCamera
add esp, 8
loc_53ec09:
add esp, 8
ret
db 090h,090h,090h
.text ends
end
