.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RwRasterDestroyP8RwRaster:near
extern _ZN8CMirrors7pBufferE:byte
extern _ZN8CMirrors8pZBufferE:byte
extern unk_c7c618:byte
extern unk_c7c724:byte
public _ZN8CMirrors8ShutDownEv
public loc_72301b
public loc_723033
.text segment byte public use32 'CODE'
_ZN8CMirrors8ShutDownEv:
mov eax, dword ptr ds:[_ZN8CMirrors7pBufferE]
push esi
xor esi, esi
cmp eax, esi
je short loc_72301b
push eax
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
mov dword ptr ds:[_ZN8CMirrors7pBufferE], esi
loc_72301b:
mov eax, dword ptr ds:[_ZN8CMirrors8pZBufferE]
cmp eax, esi
je short loc_723033
push eax
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
mov dword ptr ds:[_ZN8CMirrors8pZBufferE], esi
loc_723033:
mov dword ptr ds:[unk_c7c724], esi
mov dword ptr ds:[unk_c7c618], esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
