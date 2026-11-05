.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicGetWorld:near
extern _RpGeometryDestroy:near
extern _RwCameraDestroy:near
extern _RwEngineInstance:byte
extern _RwFrameDestroyHierarchy:near
extern _RwResourcesFreeResEntry:near
extern _Z14RpLightDestroyP7RpLight:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern __rwObjectHasFrameReleaseFrame:near
extern _atomicTKList:byte
extern _clumpTKList:byte
extern unk_c924ac:byte
extern unk_c924d8:byte
extern unk_c924dc:byte
public _ClumpTidyDestroyClump
public loc_749546
public loc_749569
public loc_749599
public loc_7495c9
public loc_7495d3
public loc_749613
public loc_749617
public loc_749621
public loc_749661
public loc_749665
public loc_749675
.text segment byte public use32 'CODE'
_ClumpTidyDestroyClump:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
push esi
push offset _clumpTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 8]
lea ecx, [esi + 8]
add esp, 8
xor ebp, ebp
cmp eax, ecx
je near ptr loc_7495c9
loc_749546:
mov edi, dword ptr [eax]
lea esi, [eax - 040h]
push esi
push offset _atomicTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 014h]
add esp, 8
cmp eax, ebp
je short loc_749569
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_749569:
mov eax, dword ptr [esi + 018h]
cmp eax, ebp
je short loc_749599
push eax
call near ptr _RpGeometryDestroy
mov ebx, dword ptr [esi + 4]
add esp, 4
cmp ebx, ebp
mov dword ptr [esi + 018h], ebp
je short loc_749599
push esi
call near ptr _RpAtomicGetWorld
add esp, 4
test eax, eax
je short loc_749599
push ebx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_749599:
push esi
call near ptr __rwObjectHasFrameReleaseFrame
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c924ac]
push esi
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
mov ecx, dword ptr [esp + 020h]
add esp, 0Ch
add ecx, 8
mov eax, edi
cmp edi, ecx
jne short loc_749546
mov esi, dword ptr [esp + 014h]
loc_7495c9:
mov eax, dword ptr [esi + 010h]
lea ebx, [esi + 010h]
cmp eax, ebx
je short loc_749617
loc_7495d3:
mov ecx, dword ptr ds:[unk_c924dc]
mov edi, dword ptr [eax]
mov esi, eax
sub esi, ecx
sub esi, 4
push esi
mov edx, dword ptr [ecx + esi*1 + 8]
lea eax, [ecx + esi*1]
mov ecx, dword ptr [ecx + esi*1 + 4]
mov dword ptr [edx], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [eax + 8], ebp
mov dword ptr [eax + 4], ebp
mov dword ptr [eax], ebp
call near ptr _Z14RpLightDestroyP7RpLight
add esp, 4
cmp esi, ebp
je short loc_749613
cmp edi, ebx
mov eax, edi
jne short loc_7495d3
loc_749613:
mov esi, dword ptr [esp + 014h]
loc_749617:
mov eax, dword ptr [esi + 018h]
lea ebx, [esi + 018h]
cmp eax, ebx
je short loc_749665
loc_749621:
mov ecx, dword ptr ds:[unk_c924d8]
mov edi, dword ptr [eax]
mov esi, eax
sub esi, ecx
sub esi, 4
push esi
mov edx, dword ptr [ecx + esi*1 + 8]
lea eax, [ecx + esi*1]
mov ecx, dword ptr [ecx + esi*1 + 4]
mov dword ptr [edx], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [eax + 8], ebp
mov dword ptr [eax + 4], ebp
mov dword ptr [eax], ebp
call near ptr _RwCameraDestroy
add esp, 4
cmp esi, ebp
je short loc_749661
cmp edi, ebx
mov eax, edi
jne short loc_749621
loc_749661:
mov esi, dword ptr [esp + 014h]
loc_749665:
mov eax, dword ptr [esi + 4]
cmp eax, ebp
je short loc_749675
push eax
call near ptr _RwFrameDestroyHierarchy
add esp, 4
loc_749675:
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c924ac]
push esi
mov ecx, dword ptr [edx + eax*1 + 4]
push ecx
call dword ptr [eax + 0148h]
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
