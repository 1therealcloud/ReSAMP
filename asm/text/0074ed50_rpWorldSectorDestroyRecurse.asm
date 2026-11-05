.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern __rpLightTieDestroy:near
extern __rpMeshDestroy:near
extern __rpTieDestroy:near
extern _sectorTKList:byte
public __rpWorldSectorDestroyRecurse
public loc_74ed78
public loc_74ed8b
public loc_74eda0
public loc_74edb0
public loc_74edbb
public loc_74edcc
public loc_74edd6
public loc_74ede7
public loc_74ee0f
public loc_74ee29
public loc_74ee42
public loc_74ee5c
public loc_74ee64
public loc_74ee7c
public loc_74ee97
public loc_74eea9
.text segment byte public use32 'CODE'
__rpWorldSectorDestroyRecurse:
push ebp
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi]
cmp eax, -2
je near ptr loc_74eea9
xor ebp, ebp
cmp eax, -1
je short loc_74eda0
mov eax, dword ptr [esi + 8]
cmp eax, ebp
je short loc_74ed78
push eax
call near ptr __rpWorldSectorDestroyRecurse
add esp, 4
loc_74ed78:
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [esi + 8], ebp
cmp eax, ebp
je short loc_74ed8b
push eax
call near ptr __rpWorldSectorDestroyRecurse
add esp, 4
loc_74ed8b:
mov dword ptr [esi + 0Ch], ebp
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0138h]
add esp, 4
pop esi
pop ebp
ret
loc_74eda0:
mov eax, dword ptr [esi + 034h]
cmp eax, ebp
je short loc_74edb0
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_74edb0:
push ebx
lea ebx, [esi + 038h]
push edi
mov edi, dword ptr [ebx]
cmp edi, ebx
je short loc_74edcc
loc_74edbb:
mov eax, edi
mov edi, dword ptr [edi]
push eax
call near ptr __rpTieDestroy
add esp, 4
cmp edi, ebx
jne short loc_74edbb
loc_74edcc:
mov edi, dword ptr [esi + 040h]
lea ebx, [esi + 040h]
cmp edi, ebx
je short loc_74ede7
loc_74edd6:
mov eax, edi
mov edi, dword ptr [edi]
push eax
call near ptr __rpLightTieDestroy
add esp, 4
cmp edi, ebx
jne short loc_74edd6
loc_74ede7:
push esi
push offset _sectorTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 8]
add esp, 8
cmp eax, ebp
je short loc_74ee0f
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov dword ptr [esi + 8], ebp
loc_74ee0f:
mov eax, dword ptr [esi + 0Ch]
cmp eax, ebp
je short loc_74ee29
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 0138h]
add esp, 4
mov dword ptr [esi + 0Ch], ebp
loc_74ee29:
mov eax, dword ptr [esi + 030h]
cmp eax, ebp
je short loc_74ee42
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr [esi + 030h], ebp
loc_74ee42:
mov eax, dword ptr [esi + 4]
cmp eax, ebp
je short loc_74ee5c
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov dword ptr [esi + 4], ebp
loc_74ee5c:
lea edi, [esi + 010h]
mov ebx, 8
loc_74ee64:
mov eax, dword ptr [edi]
cmp eax, ebp
je short loc_74ee7c
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 0138h]
add esp, 4
mov dword ptr [edi], ebp
loc_74ee7c:
add edi, 4
dec ebx
jne short loc_74ee64
mov eax, dword ptr [esi + 078h]
pop edi
cmp eax, ebp
pop ebx
je short loc_74ee97
push eax
call near ptr __rpMeshDestroy
add esp, 4
mov dword ptr [esi + 078h], ebp
loc_74ee97:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0138h]
add esp, 4
pop esi
pop ebp
ret
loc_74eea9:
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [ecx + 0138h]
add esp, 4
pop esi
pop ebp
ret
db 090h,090h,090h,090h
.text ends
end
