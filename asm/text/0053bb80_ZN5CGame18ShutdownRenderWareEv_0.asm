.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern Scene:byte
extern _Z13CameraDestroyP8RwCamera:near
extern _Z13LightsDestroyP7RpWorld:near
extern _Z14RpWorldDestroyP7RpWorld:near
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
extern _Z16DestroyDebugFontv:near
extern _Z19RpWorldRemoveCameraP7RpWorldP8RwCamera:near
extern _ZN11CPlayerInfo16DeletePlayerSkinEv:near
extern _ZN11CPlayerSkin8ShutdownEv:near
extern _ZN12CPostEffects5CloseEv:near
extern _ZN14CLoadingScreen8ShutdownEb:near
extern _ZN18CVisibilityPlugins8ShutdownEv:near
extern _ZN4CHud8ShutdownEv:near
extern _ZN5CFont8ShutdownEv:near
extern _ZN5CGame17m_pWorkingMatrix1E:byte
extern _ZN5CGame17m_pWorkingMatrix2E:byte
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld7PlayersE:byte
extern sub_730900:near
public _ZN5CGame18ShutdownRenderWareEv_0
public loc_53bbb1
.text segment byte public use32 'CODE'
_ZN5CGame18ShutdownRenderWareEv_0:
mov eax, dword ptr ds:[_ZN5CGame17m_pWorkingMatrix1E]
push esi
push eax
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
mov ecx, dword ptr ds:[_ZN5CGame17m_pWorkingMatrix2E]
push ecx
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
push 0
call near ptr _ZN14CLoadingScreen8ShutdownEb
add esp, 0Ch
call near ptr _ZN4CHud8ShutdownEv
call near ptr _ZN5CFont8ShutdownEv
mov esi, offset _ZN6CWorld7PlayersE
loc_53bbb1:
mov ecx, esi
call near ptr _ZN11CPlayerInfo16DeletePlayerSkinEv
add esi, 0190h
cmp esi, offset _ZN6CWorld11ms_aSectorsE
jl short loc_53bbb1
call near ptr _ZN11CPlayerSkin8ShutdownEv
call near ptr _Z16DestroyDebugFontv
mov edx, dword ptr ds:[Scene]
push edx
call near ptr _Z13LightsDestroyP7RpWorld
call near ptr _ZN18CVisibilityPlugins8ShutdownEv
mov eax, dword ptr ds:[Camera]
mov ecx, dword ptr ds:[Scene]
push eax
push ecx
call near ptr _Z19RpWorldRemoveCameraP7RpWorldP8RwCamera
mov edx, dword ptr ds:[Scene]
push edx
call near ptr _Z14RpWorldDestroyP7RpWorld
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z13CameraDestroyP8RwCamera
add esp, 014h
mov dword ptr ds:[Scene], 0
mov dword ptr ds:[Camera], 0
call near ptr sub_730900
pop esi
jmp near ptr _ZN12CPostEffects5CloseEv
db 090h,090h,090h,090h
.text ends
end
