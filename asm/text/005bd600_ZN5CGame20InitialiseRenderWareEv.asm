.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern Scene:byte
extern TheCamera:byte
extern _D3DDeviceRestoreCallback:near
extern _Z10CameraSizeP8RwCameraP6RwRectff:near
extern _Z12LightsCreateP7RpWorld:near
extern _Z13CameraDestroyP8RwCamera:near
extern _Z13RpWorldCreateP6RwBBox:near
extern _Z13RwFrameCreatev:near
extern _Z14RwCameraCreatev:near
extern _Z14RwMatrixCreatev:near
extern _Z14RwRasterCreateiiii:near
extern _Z15CreateDebugFontv:near
extern _Z15ValidateVersionv:near
extern _Z16RpWorldAddCameraP7RpWorldP8RwCamera:near
extern _Z23RwCameraSetFarClipPlaneP8RwCameraf:near
extern _Z24RwCameraSetNearClipPlaneP8RwCameraf:near
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
extern _ZN11CPlayerSkin10InitialiseEv:near
extern _ZN12CPostEffects10InitialiseEv:near
extern _ZN18CVisibilityPlugins10InitialiseEv:near
extern _ZN4CHud10InitialiseEv:near
extern _ZN5CFont10InitialiseEv:near
extern _ZN5CGame17m_pWorkingMatrix1E:byte
extern _ZN5CGame17m_pWorkingMatrix2E:byte
extern _ZN7CCamera11SetRwCameraEP8RwCamera:near
extern _ZN7CCamera4InitEv:near
extern _ZN9CTxdStore10InitialiseEv:near
extern __rwD3D9DeviceGetRestoreCallback:near
extern __rwD3D9DeviceSetRestoreCallback:near
extern _savedD3DDeviceRestoreCallback:byte
extern sub_730830:near
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN5CGame20InitialiseRenderWareEv
public loc_5bd678
public loc_5bd683
public loc_5bd746
public loc_5bd74c
.text segment byte public use32 'CODE'
_ZN5CGame20InitialiseRenderWareEv:
sub esp, 018h
push ebx
push esi
push edi
call near ptr _Z15ValidateVersionv
call near ptr sub_730830
call near ptr _ZN9CTxdStore10InitialiseEv
call near ptr _ZN18CVisibilityPlugins10InitialiseEv
mov edi, dword ptr ds:[unk_c17048]
mov ebx, dword ptr ds:[unk_c17044]
call near ptr _Z14RwCameraCreatev
mov esi, eax
test esi, esi
je short loc_5bd678
call near ptr _Z13RwFrameCreatev
push eax
push esi
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
push 2
push 0
push edi
push ebx
call near ptr _Z14RwRasterCreateiiii
push 1
push 0
push edi
push ebx
mov dword ptr [esi + 060h], eax
call near ptr _Z14RwRasterCreateiiii
mov ecx, dword ptr [esi + 4]
add esp, 028h
test ecx, ecx
mov dword ptr [esi + 064h], eax
je short loc_5bd678
mov ecx, dword ptr [esi + 060h]
test ecx, ecx
je short loc_5bd678
cmp dword ptr [ecx], 0
je short loc_5bd678
test eax, eax
je short loc_5bd678
cmp dword ptr [eax], 0
jne short loc_5bd683
loc_5bd678:
push esi
call near ptr _Z13CameraDestroyP8RwCamera
add esp, 4
xor esi, esi
loc_5bd683:
pop edi
mov dword ptr ds:[Camera], esi
test esi, esi
pop esi
pop ebx
je near ptr loc_5bd746
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4InitEv
mov eax, dword ptr ds:[Camera]
push eax
mov ecx, offset TheCamera
call near ptr _ZN7CCamera11SetRwCameraEP8RwCamera
mov ecx, dword ptr ds:[Camera]
push 044FA0000h
push ecx
call near ptr _Z23RwCameraSetFarClipPlaneP8RwCameraf
mov edx, dword ptr ds:[Camera]
push 03F666666h
push edx
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
mov eax, dword ptr ds:[Camera]
push 03FAAAAABh
push 03F333333h
push 0
push eax
call near ptr _Z10CameraSizeP8RwCameraP6RwRectff
lea ecx, [esp + 020h]
push ecx
mov dword ptr [esp + 02Ch], 0461C4000h
mov dword ptr [esp + 028h], 0461C4000h
mov dword ptr [esp + 024h], 0461C4000h
mov dword ptr [esp + 038h], 0C61C4000h
mov dword ptr [esp + 034h], 0C61C4000h
mov dword ptr [esp + 030h], 0C61C4000h
call near ptr _Z13RpWorldCreateP6RwBBox
add esp, 024h
test eax, eax
mov dword ptr ds:[Scene], eax
jne short loc_5bd74c
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z13CameraDestroyP8RwCamera
add esp, 4
mov dword ptr ds:[Camera], 0
loc_5bd746:
xor al, al
add esp, 018h
ret
loc_5bd74c:
mov ecx, dword ptr ds:[Camera]
push ecx
push eax
call near ptr _Z16RpWorldAddCameraP7RpWorldP8RwCamera
mov edx, dword ptr ds:[Scene]
push edx
call near ptr _Z12LightsCreateP7RpWorld
call near ptr _Z15CreateDebugFontv
call near ptr _ZN5CFont10InitialiseEv
call near ptr _ZN4CHud10InitialiseEv
call near ptr _ZN11CPlayerSkin10InitialiseEv
call near ptr _ZN12CPostEffects10InitialiseEv
call near ptr _Z14RwMatrixCreatev
mov dword ptr ds:[_ZN5CGame17m_pWorkingMatrix1E], eax
call near ptr _Z14RwMatrixCreatev
mov dword ptr ds:[_ZN5CGame17m_pWorkingMatrix2E], eax
call near ptr __rwD3D9DeviceGetRestoreCallback
push offset _D3DDeviceRestoreCallback
mov dword ptr ds:[_savedD3DDeviceRestoreCallback], eax
call near ptr __rwD3D9DeviceSetRestoreCallback
add esp, 010h
mov al, 1
add esp, 018h
ret
db 090h
.text ends
end
