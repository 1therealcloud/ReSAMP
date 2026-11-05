.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicGetWorld:near
extern _RpGeometryCreateSpace:near
extern _RpGeometryDestroy:near
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern _Z13RpClumpCreatev:near
extern _Z13RwFrameCreatev:near
extern _Z14RpAtomicCreatev:near
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z17_rpGeometryAddRefP10RpGeometry:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern __rwObjectHasFrameReleaseFrame:near
extern _atomicTKList:byte
extern unk_c924ac:byte
public _RpClumpCreateSpace
public loc_74998c
public loc_7499a7
public loc_7499df
public loc_749a0c
public loc_749a40
public loc_749a72
public loc_749aa5
public loc_749aec
.text segment byte public use32 'CODE'
_RpClumpCreateSpace:
mov eax, dword ptr [esp + 8]
push ebx
push ebp
push esi
push edi
push eax
call near ptr _RpGeometryCreateSpace
mov ebx, eax
add esp, 4
test ebx, ebx
jne short loc_74998c
pop edi
pop esi
pop ebp
pop ebx
ret
loc_74998c:
call near ptr _Z13RwFrameCreatev
mov ebp, eax
test ebp, ebp
jne short loc_7499a7
push ebx
call near ptr _RpGeometryDestroy
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7499a7:
mov edx, dword ptr [esp + 014h]
lea ecx, [ebp + 040h]
mov eax, dword ptr [edx]
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
call near ptr _Z14RpAtomicCreatev
mov esi, eax
test esi, esi
jne short loc_7499df
push ebp
call near ptr _Z14RwFrameDestroyP7RwFrame
push ebx
call near ptr _RpGeometryDestroy
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7499df:
call near ptr _Z13RpClumpCreatev
mov edi, eax
test edi, edi
jne near ptr loc_749a72
push esi
push offset _atomicTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 014h]
add esp, 8
test eax, eax
je short loc_749a0c
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_749a0c:
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_749a40
push eax
call near ptr _RpGeometryDestroy
mov edi, dword ptr [esi + 4]
add esp, 4
test edi, edi
mov dword ptr [esi + 018h], 0
je short loc_749a40
push esi
call near ptr _RpAtomicGetWorld
add esp, 4
test eax, eax
je short loc_749a40
push edi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_749a40:
push esi
call near ptr __rwObjectHasFrameReleaseFrame
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c924ac]
push esi
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
push ebp
call near ptr _Z14RwFrameDestroyP7RwFrame
push ebx
call near ptr _RpGeometryDestroy
add esp, 014h
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
ret
loc_749a72:
push ebp
push esi
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
mov cl, byte ptr [esi + 3]
mov eax, dword ptr [esi + 018h]
add esp, 8
or cl, 1
cmp ebx, eax
mov byte ptr [esi + 3], cl
je short loc_749aec
push ebx
call near ptr _Z17_rpGeometryAddRefP10RpGeometry
mov eax, dword ptr [esi + 018h]
add esp, 4
test eax, eax
je short loc_749aa5
push eax
call near ptr _RpGeometryDestroy
add esp, 4
loc_749aa5:
mov dword ptr [esi + 018h], ebx
mov eax, dword ptr [ebx + 05Ch]
add eax, 4
lea ecx, [esi + 01Ch]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esi + 4]
test eax, eax
mov dword ptr [esp + 018h], eax
je short loc_749aec
push esi
call near ptr _RpAtomicGetWorld
add esp, 4
test eax, eax
je short loc_749aec
mov ecx, dword ptr [esp + 018h]
push ecx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_749aec:
mov dl, byte ptr [esi + 2]
push ebx
and dl, 0FBh
mov byte ptr [esi + 2], dl
call near ptr _RpGeometryDestroy
mov edx, dword ptr [edi + 8]
lea eax, [edi + 8]
lea ecx, [esi + 040h]
mov dword ptr [esi + 044h], eax
add esp, 4
mov dword ptr [ecx], edx
mov edx, dword ptr [eax]
mov dword ptr [edx + 4], ecx
mov dword ptr [eax], ecx
mov dword ptr [esi + 03Ch], edi
mov dword ptr [edi + 4], ebp
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
.text ends
end
