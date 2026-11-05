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
public _ClumpTidyDestroyAtomic
public loc_7496c4
public loc_7496f8
.text segment byte public use32 'CODE'
_ClumpTidyDestroyAtomic:
push esi
mov esi, dword ptr [esp + 8]
push edi
push esi
push offset _atomicTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 014h]
add esp, 8
test eax, eax
je short loc_7496c4
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_7496c4:
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_7496f8
push eax
call near ptr _RpGeometryDestroy
mov edi, dword ptr [esi + 4]
add esp, 4
test edi, edi
mov dword ptr [esi + 018h], 0
je short loc_7496f8
push esi
call near ptr _RpAtomicGetWorld
add esp, 4
test eax, eax
je short loc_7496f8
push edi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_7496f8:
push esi
call near ptr __rwObjectHasFrameReleaseFrame
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c924ac]
push esi
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 0Ch
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
