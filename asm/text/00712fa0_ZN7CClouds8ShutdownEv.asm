.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN7CClouds5ms_vcE:byte
extern _texCloudmasked:byte
extern gpCloudTex:byte
public _ZN7CClouds8ShutdownEv
.text segment byte public use32 'CODE'
_ZN7CClouds8ShutdownEv:
mov eax, dword ptr ds:[gpCloudTex]
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
mov ecx, dword ptr ds:[_texCloudmasked]
push ecx
mov dword ptr ds:[gpCloudTex], 0
call near ptr _Z16RwTextureDestroyP9RwTexture
mov edx, dword ptr ds:[_ZN7CClouds5ms_vcE]
push edx
mov dword ptr ds:[_texCloudmasked], 0
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 0Ch
mov dword ptr ds:[_ZN7CClouds5ms_vcE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
