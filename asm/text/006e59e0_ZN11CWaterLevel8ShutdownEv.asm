.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _texSeabd32:byte
extern _texWaterclear256:byte
extern _texWaterwake:byte
public _ZN11CWaterLevel8ShutdownEv
public loc_6e59fc
public loc_6e5a18
public loc_6e5a34
.text segment byte public use32 'CODE'
_ZN11CWaterLevel8ShutdownEv:
mov eax, dword ptr ds:[_texWaterclear256]
test eax, eax
je short loc_6e59fc
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr ds:[_texWaterclear256], 0
loc_6e59fc:
mov eax, dword ptr ds:[_texSeabd32]
test eax, eax
je short loc_6e5a18
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr ds:[_texSeabd32], 0
loc_6e5a18:
mov eax, dword ptr ds:[_texWaterwake]
test eax, eax
je short loc_6e5a34
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr ds:[_texWaterwake], 0
loc_6e5a34:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
