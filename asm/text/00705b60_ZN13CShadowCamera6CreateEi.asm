.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameCreatev:near
extern _Z14RwCameraCreatev:near
extern _Z14RwRasterCreateiiii:near
extern _Z15RwTextureCreateP8RwRaster:near
extern _Z21RwCameraSetProjectionP8RwCamera18RwCameraProjection:near
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
extern _ZN13CShadowCamera7DestroyEv:near
public _ZN13CShadowCamera6CreateEi
public loc_705bda
.text segment byte public use32 'CODE'
_ZN13CShadowCamera6CreateEi:
push esi
push edi
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
mov edi, 1
shl edi, cl
call near ptr _Z14RwCameraCreatev
test eax, eax
mov dword ptr [esi], eax
je short loc_705bda
call near ptr _Z13RwFrameCreatev
push eax
mov eax, dword ptr [esi]
push eax
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 4]
add esp, 8
test eax, eax
je short loc_705bda
push 5
push 0
push edi
push edi
call near ptr _Z14RwRasterCreateiiii
add esp, 010h
test eax, eax
je short loc_705bda
mov edx, dword ptr [esi]
push eax
mov dword ptr [edx + 060h], eax
call near ptr _Z15RwTextureCreateP8RwRaster
add esp, 4
test eax, eax
mov dword ptr [esi + 4], eax
je short loc_705bda
mov byte ptr [eax + 051h], 033h
mov eax, dword ptr [esi + 4]
mov byte ptr [eax + 050h], 2
mov ecx, dword ptr [esi]
push 2
push ecx
call near ptr _Z21RwCameraSetProjectionP8RwCamera18RwCameraProjection
mov eax, dword ptr [esi]
add esp, 8
pop edi
pop esi
ret 4
loc_705bda:
mov ecx, esi
call near ptr _ZN13CShadowCamera7DestroyEv
pop edi
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
