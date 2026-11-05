.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwResourcesFreeResEntry:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern __rpLightTieDestroy:near
extern __rpMeshDestroy:near
extern __rpTieDestroy:near
extern _sectorTKList:byte
public __rpWorldSectorDeinstanceAll
public loc_74ecb0
public loc_74ecc5
public loc_74ecd5
public loc_74ece5
public loc_74ecf0
public loc_74ed01
public loc_74ed0b
public loc_74ed1c
public loc_74ed43
.text segment byte public use32 'CODE'
__rpWorldSectorDeinstanceAll:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
cmp eax, -2
je near ptr loc_74ed43
loc_74ecb0:
cmp eax, -1
je short loc_74ecd5
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_74ecc5
push eax
call near ptr __rpWorldSectorDeinstanceAll
add esp, 4
loc_74ecc5:
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_74ed43
mov eax, dword ptr [esi]
cmp eax, -2
jne short loc_74ecb0
pop esi
ret
loc_74ecd5:
mov eax, dword ptr [esi + 034h]
test eax, eax
je short loc_74ece5
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_74ece5:
push ebx
lea ebx, [esi + 038h]
push edi
mov edi, dword ptr [ebx]
cmp edi, ebx
je short loc_74ed01
loc_74ecf0:
mov eax, edi
mov edi, dword ptr [edi]
push eax
call near ptr __rpTieDestroy
add esp, 4
cmp edi, ebx
jne short loc_74ecf0
loc_74ed01:
mov edi, dword ptr [esi + 040h]
lea ebx, [esi + 040h]
cmp edi, ebx
je short loc_74ed1c
loc_74ed0b:
mov eax, edi
mov edi, dword ptr [edi]
push eax
call near ptr __rpLightTieDestroy
add esp, 4
cmp edi, ebx
jne short loc_74ed0b
loc_74ed1c:
push esi
push offset _sectorTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 078h]
add esp, 8
test eax, eax
pop edi
pop ebx
je short loc_74ed43
push eax
call near ptr __rpMeshDestroy
add esp, 4
mov dword ptr [esi + 078h], 0
loc_74ed43:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
