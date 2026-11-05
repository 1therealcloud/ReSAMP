.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwCameraDestroy:near
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RwRasterDestroyP8RwRaster:near
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
public _Z13CameraDestroyP8RwCamera
public loc_72fdb3
public loc_72fdd6
public loc_72fdf9
public loc_72fe04
.text segment byte public use32 'CODE'
_Z13CameraDestroyP8RwCamera:
push ebx
mov ebx, dword ptr [esp + 8]
test ebx, ebx
je short loc_72fe04
push esi
mov esi, dword ptr [ebx + 4]
test esi, esi
push edi
je short loc_72fdb3
push 0
push ebx
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
push esi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 0Ch
loc_72fdb3:
mov esi, dword ptr [ebx + 060h]
test esi, esi
je short loc_72fdd6
mov edi, dword ptr [esi]
push esi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
test edi, edi
je short loc_72fdd6
cmp edi, esi
je short loc_72fdd6
push edi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
loc_72fdd6:
mov esi, dword ptr [ebx + 064h]
test esi, esi
je short loc_72fdf9
mov edi, dword ptr [esi]
push esi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
test edi, edi
je short loc_72fdf9
cmp edi, esi
je short loc_72fdf9
push edi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
loc_72fdf9:
push ebx
call near ptr _RwCameraDestroy
add esp, 4
pop edi
pop esi
loc_72fe04:
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
