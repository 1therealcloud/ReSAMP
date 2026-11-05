.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwCameraDestroy:near
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RwRasterDestroyP8RwRaster:near
extern _Z16RwTextureDestroyP9RwTexture:near
extern _Z18RwTextureSetRasterP9RwTextureP8RwRaster:near
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
public _ZN13CShadowCamera7DestroyEv
public loc_705422
public loc_70543c
public loc_70545e
public loc_70546f
.text segment byte public use32 'CODE'
_ZN13CShadowCamera7DestroyEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
test eax, eax
je short loc_70546f
push edi
mov edi, dword ptr [eax + 4]
test edi, edi
je short loc_705422
push 0
push eax
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
push edi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 0Ch
loc_705422:
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 060h]
test ecx, ecx
pop edi
je short loc_70543c
push ecx
mov dword ptr [eax + 060h], 0
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
loc_70543c:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_70545e
push 0
push eax
call near ptr _Z18RwTextureSetRasterP9RwTextureP8RwRaster
mov eax, dword ptr [esi + 4]
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 0Ch
mov dword ptr [esi + 4], 0
loc_70545e:
mov ecx, dword ptr [esi]
push ecx
call near ptr _RwCameraDestroy
add esp, 4
mov dword ptr [esi], 0
loc_70546f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
