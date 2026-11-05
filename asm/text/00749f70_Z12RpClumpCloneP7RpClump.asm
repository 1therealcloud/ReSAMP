.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _DestroyClumpCamera:near
extern _DestroyClumpLight:near
extern _RpAtomicSetGeometry:near
extern _RpClumpForAllCameras:near
extern _RpClumpRemoveLight:near
extern _RwEngineInstance:byte
extern _RwFrameDestroyHierarchy:near
extern _RwResourcesFreeResEntry:near
extern _Z10RwErrorSetP7RwError:near
extern _Z13RpAtomicCloneP8RpAtomic:near
extern _Z13RpClumpCreatev:near
extern _Z14RpLightDestroyP7RpLight:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _Z8_rwerroriz:near
extern __rwFrameCloneAndLinkClones:near
extern __rwFramePurgeClone:near
extern __rwObjectHasFrameReleaseFrame:near
extern __rwPluginRegistryCopyObject:near
extern _atomicTKList:byte
extern _clumpTKList:byte
extern unk_c924ac:byte
extern unk_c924dc:byte
public _Z12RpClumpCloneP7RpClump
public loc_749fb9
public loc_749fd1
public loc_749fdf
public loc_74a015
public loc_74a02b
public loc_74a071
public loc_74a07b
public loc_74a099
public loc_74a0df
public loc_74a0e7
public loc_74a117
public loc_74a12f
public loc_74a139
public loc_74a15d
public loc_74a17d
public loc_74a197
public loc_74a1a1
.text segment byte public use32 'CODE'
_Z12RpClumpCloneP7RpClump:
sub esp, 014h
push ebx
push ebp
push esi
push edi
call near ptr _Z13RpClumpCreatev
mov ebp, eax
test ebp, ebp
mov dword ptr [esp + 01Ch], ebp
je near ptr loc_74a197
mov esi, dword ptr [esp + 028h]
mov eax, dword ptr [esi + 4]
push eax
call near ptr __rwFrameCloneAndLinkClones
add esp, 4
mov dword ptr [ebp + 4], eax
test eax, eax
jne short loc_74a015
push ebp
push offset _clumpTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [ebp + 8]
lea ebx, [ebp + 8]
add esp, 8
cmp eax, ebx
je short loc_749fd1
loc_749fb9:
mov edi, dword ptr [eax]
lea esi, [eax - 040h]
push esi
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 4
test esi, esi
je short loc_749fd1
cmp edi, ebx
mov eax, edi
jne short loc_749fb9
loc_749fd1:
mov eax, dword ptr [ebp + 010h]
lea ebx, [ebp + 010h]
cmp eax, ebx
je near ptr loc_74a15d
loc_749fdf:
mov ecx, dword ptr ds:[unk_c924dc]
mov esi, eax
sub esi, ecx
mov edi, dword ptr [eax]
mov ecx, dword ptr [ecx + esi*1 - 4]
sub esi, 4
push esi
push ecx
call near ptr _RpClumpRemoveLight
push esi
call near ptr _Z14RpLightDestroyP7RpLight
add esp, 0Ch
test esi, esi
je near ptr loc_74a15d
cmp edi, ebx
mov eax, edi
jne short loc_749fdf
jmp near ptr loc_74a15d
loc_74a015:
mov eax, dword ptr [esi + 8]
lea ebx, [esi + 8]
cmp eax, ebx
mov dword ptr [esp + 020h], 1
je near ptr loc_74a0e7
loc_74a02b:
mov edi, dword ptr [eax]
lea ebp, [eax - 040h]
push ebp
call near ptr _Z13RpAtomicCloneP8RpAtomic
mov esi, eax
add esp, 4
test esi, esi
je short loc_74a071
mov eax, dword ptr [ebp + 4]
test eax, eax
je short loc_74a07b
mov edx, dword ptr [eax + 0A0h]
push edx
push esi
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
mov al, byte ptr [esi + 3]
push esi
or al, 1
mov byte ptr [esi + 3], al
mov eax, dword ptr [esp + 028h]
push eax
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
add esp, 010h
cmp edi, ebx
mov eax, edi
jne short loc_74a02b
jmp short loc_74a0df
loc_74a071:
mov dword ptr [esp + 020h], 0
jmp short loc_74a0df
loc_74a07b:
push esi
push offset _atomicTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 014h]
add esp, 8
test eax, eax
je short loc_74a099
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_74a099:
push 0
push 0
push esi
call near ptr _RpAtomicSetGeometry
push esi
call near ptr __rwObjectHasFrameReleaseFrame
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c924ac]
push esi
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
push 5
mov dword ptr [esp + 02Ch], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 030h], eax
lea eax, [esp + 02Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 020h
loc_74a0df:
mov esi, dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 01Ch]
loc_74a0e7:
mov ecx, dword ptr [esi + 4]
push ecx
call near ptr __rwFramePurgeClone
mov eax, dword ptr [esp + 024h]
add esp, 4
test eax, eax
jne near ptr loc_74a1a1
push ebp
push offset _clumpTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [ebp + 8]
lea ebx, [ebp + 8]
add esp, 8
cmp eax, ebx
je short loc_74a12f
loc_74a117:
mov edi, dword ptr [eax]
lea esi, [eax - 040h]
push esi
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 4
test esi, esi
je short loc_74a12f
cmp edi, ebx
mov eax, edi
jne short loc_74a117
loc_74a12f:
mov ecx, dword ptr [ebp + 010h]
lea edi, [ebp + 010h]
cmp ecx, edi
je short loc_74a15d
loc_74a139:
mov esi, dword ptr ds:[unk_c924dc]
mov eax, ecx
sub eax, esi
mov esi, dword ptr [ecx]
sub eax, 4
push 0
push eax
call near ptr _DestroyClumpLight
add esp, 8
test eax, eax
je short loc_74a15d
cmp esi, edi
mov ecx, esi
jne short loc_74a139
loc_74a15d:
push 0
push offset _DestroyClumpCamera
push ebp
call near ptr _RpClumpForAllCameras
mov eax, dword ptr [ebp + 4]
add esp, 0Ch
test eax, eax
je short loc_74a17d
push eax
call near ptr _RwFrameDestroyHierarchy
add esp, 4
loc_74a17d:
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c924ac]
push ebp
mov ecx, dword ptr [edx + eax*1 + 4]
push ecx
call dword ptr [eax + 0148h]
add esp, 8
loc_74a197:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 014h
ret
loc_74a1a1:
mov edx, dword ptr [esi + 028h]
push esi
push ebp
push offset _clumpTKList
mov dword ptr [ebp + 028h], edx
call near ptr __rwPluginRegistryCopyObject
add esp, 0Ch
mov eax, ebp
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
.text ends
end
