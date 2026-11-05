.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CameraUpdateZShiftScale:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
public _Z24RwCameraSetNearClipPlaneP8RwCameraf
public loc_7ee1f8
.text segment byte public use32 'CODE'
_Z24RwCameraSetNearClipPlaneP8RwCameraf:
fld dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push esi
fstp dword ptr [esi + 080h]
call near ptr _CameraUpdateZShiftScale
mov eax, dword ptr [esi + 4]
add esp, 4
test eax, eax
je short loc_7ee1f8
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_7ee1f8:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
