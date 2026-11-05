.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern __rwObjectHasFrameReleaseFrame:near
extern _lightTKList:byte
extern unk_c925d8:byte
public _LightTidyDestroyLight
.text segment byte public use32 'CODE'
_LightTidyDestroyLight:
push esi
mov esi, dword ptr [esp + 8]
push esi
push offset _lightTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
push esi
call near ptr __rwObjectHasFrameReleaseFrame
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c925d8]
push esi
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 014h
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
