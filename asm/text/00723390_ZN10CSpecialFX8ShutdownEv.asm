.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RwRasterDestroyP8RwRaster:near
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN10C3dMarkers8ShutdownEv:near
extern _ZN8CMirrors7pBufferE:byte
extern _ZN8CMirrors8pZBufferE:byte
extern gpFinishFlagTex:byte
extern unk_c7c618:byte
extern unk_c7c724:byte
public _ZN10CSpecialFX8ShutdownEv
public loc_7233b0
public loc_7233c8
public loc_7233e0
.text segment byte public use32 'CODE'
_ZN10CSpecialFX8ShutdownEv:
push esi
call near ptr _ZN10C3dMarkers8ShutdownEv
mov eax, dword ptr ds:[gpFinishFlagTex]
xor esi, esi
cmp eax, esi
je short loc_7233b0
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr ds:[gpFinishFlagTex], esi
loc_7233b0:
mov eax, dword ptr ds:[_ZN8CMirrors7pBufferE]
cmp eax, esi
je short loc_7233c8
push eax
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
mov dword ptr ds:[_ZN8CMirrors7pBufferE], esi
loc_7233c8:
mov eax, dword ptr ds:[_ZN8CMirrors8pZBufferE]
cmp eax, esi
je short loc_7233e0
push eax
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
mov dword ptr ds:[_ZN8CMirrors8pZBufferE], esi
loc_7233e0:
mov dword ptr ds:[unk_c7c724], esi
mov dword ptr ds:[unk_c7c618], esi
pop esi
ret
db 090h,090h
.text ends
end
