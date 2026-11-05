.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicGetWorld:near
extern _RpGeometryDestroy:near
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern __rwObjectHasFrameReleaseFrame:near
extern _atomicTKList:byte
extern unk_c924ac:byte
public _Z15RpAtomicDestroyP8RpAtomic
public loc_749de4
public loc_749e18
.text segment byte public use32 'CODE'
_Z15RpAtomicDestroyP8RpAtomic:
push esi
mov esi, dword ptr [esp + 8]
push edi
push esi
push offset _atomicTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 014h]
add esp, 8
test eax, eax
je short loc_749de4
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_749de4:
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_749e18
push eax
call near ptr _RpGeometryDestroy
mov edi, dword ptr [esi + 4]
add esp, 4
test edi, edi
mov dword ptr [esi + 018h], 0
je short loc_749e18
push esi
call near ptr _RpAtomicGetWorld
add esp, 4
test eax, eax
je short loc_749e18
push edi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_749e18:
push esi
call near ptr __rwObjectHasFrameReleaseFrame
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c924ac]
push esi
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 0Ch
mov eax, 1
pop edi
pop esi
ret
db 090h
.text ends
end
