.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z27_rpMaterialListDeinitializeP14RpMaterialList:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern __rpMeshDestroy:near
extern __rpWorldSectorDeinstanceAll:near
extern __rpWorldSectorDestroyRecurse:near
extern _worldTKList:byte
extern unk_c9254c:byte
public _Z14RpWorldDestroyP7RpWorld
public loc_74f634
public loc_74f646
public loc_74f670
public loc_74f67a
public loc_74f696
public loc_74f69d
public loc_74f6aa
public loc_74f6ae
public loc_74f6d2
public loc_74f6fb
public loc_74f708
.text segment byte public use32 'CODE'
_Z14RpWorldDestroyP7RpWorld:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9254c]
sub esp, 0100h
lea edx, [ecx + eax*1 + 4]
push ebx
mov ebx, dword ptr [esp + 0108h]
mov eax, dword ptr [edx]
push esi
cmp eax, edx
je short loc_74f670
loc_74f634:
mov esi, dword ptr [eax - 8]
lea ecx, [eax - 8]
cmp esi, ebx
je short loc_74f646
mov eax, dword ptr [eax]
cmp eax, edx
jne short loc_74f634
jmp short loc_74f670
loc_74f646:
mov edx, dword ptr [ecx + 0Ch]
mov eax, dword ptr [ecx + 8]
push ecx
mov dword ptr [edx], eax
mov edx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 4], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9254c]
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
loc_74f670:
mov esi, dword ptr [ebx + 01Ch]
push edi
xor edi, edi
test esi, esi
je short loc_74f6ae
loc_74f67a:
cmp dword ptr [esi], 0
jge short loc_74f69d
mov eax, dword ptr [esi + 078h]
test eax, eax
je short loc_74f696
push eax
call near ptr __rpMeshDestroy
add esp, 4
mov dword ptr [esi + 078h], 0
loc_74f696:
mov esi, dword ptr [esp + edi*4 + 0Ch]
dec edi
jmp short loc_74f6aa
loc_74f69d:
mov eax, esi
mov esi, dword ptr [esi + 8]
inc edi
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [esp + edi*4 + 0Ch], eax
loc_74f6aa:
test edi, edi
jge short loc_74f67a
loc_74f6ae:
lea ecx, [ebx + 010h]
push ecx
call near ptr _Z27_rpMaterialListDeinitializeP14RpMaterialList
mov al, byte ptr [ebx + 3]
add esp, 4
test al, 1
mov eax, dword ptr [ebx + 01Ch]
pop edi
je short loc_74f6fb
test eax, eax
je short loc_74f6d2
push eax
call near ptr __rpWorldSectorDeinstanceAll
add esp, 4
loc_74f6d2:
push ebx
push offset _worldTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov edx, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [edx + 0138h]
add esp, 0Ch
mov eax, 1
pop esi
pop ebx
add esp, 0100h
ret
loc_74f6fb:
test eax, eax
je short loc_74f708
push eax
call near ptr __rpWorldSectorDestroyRecurse
add esp, 4
loc_74f708:
push ebx
push offset _worldTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [eax + 0138h]
add esp, 0Ch
mov eax, 1
pop esi
pop ebx
add esp, 0100h
ret
.text ends
end
