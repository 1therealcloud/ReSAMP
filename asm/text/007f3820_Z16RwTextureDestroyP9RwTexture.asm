.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z15RwRasterDestroyP8RwRaster:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _textureTKList:byte
extern unk_c97b4c:byte
public _Z16RwTextureDestroyP9RwTexture
public loc_7f385c
public loc_7f3871
public loc_7f3892
.text segment byte public use32 'CODE'
_Z16RwTextureDestroyP9RwTexture:
push esi
mov esi, dword ptr [esp + 8]
mov edx, dword ptr [esi + 054h]
dec edx
mov eax, edx
mov dword ptr [esi + 054h], edx
test eax, eax
jg short loc_7f3892
inc eax
push esi
push offset _textureTKList
mov dword ptr [esi + 054h], eax
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 4]
add esp, 8
test eax, eax
je short loc_7f385c
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 8]
mov dword ptr [eax], ecx
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [edx + 4], eax
loc_7f385c:
mov eax, dword ptr [esi]
test eax, eax
je short loc_7f3871
push eax
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
mov dword ptr [esi], 0
loc_7f3871:
mov eax, dword ptr [esi + 054h]
push esi
dec eax
mov dword ptr [esi + 054h], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
mov edx, dword ptr [ecx + eax*1 + 8]
push edx
call dword ptr [eax + 0148h]
add esp, 8
loc_7f3892:
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
