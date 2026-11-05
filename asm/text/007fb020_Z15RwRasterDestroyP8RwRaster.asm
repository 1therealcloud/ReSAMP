.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _rasterTKList:byte
extern unk_c980d8:byte
public _Z15RwRasterDestroyP8RwRaster
.text segment byte public use32 'CODE'
_Z15RwRasterDestroyP8RwRaster:
push esi
mov esi, dword ptr [esp + 8]
push esi
push offset _rasterTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push esi
push 0
call dword ptr [eax + 05Ch]
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c980d8]
push esi
mov edx, dword ptr [ecx + eax*1 + 060h]
push edx
call dword ptr [eax + 0148h]
add esp, 01Ch
mov eax, 1
pop esi
ret
db 090h,090h
.text ends
end
