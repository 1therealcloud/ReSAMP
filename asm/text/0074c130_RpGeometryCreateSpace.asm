.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryCreate:near
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
extern _Z27_rpMaterialListDeinitializeP14RpMaterialList:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern __rpMeshDestroy:near
extern _geometryTKList:byte
public _RpGeometryCreateSpace
public loc_74c158
public loc_74c185
public loc_74c1a6
public loc_74c1ce
public loc_74c1ef
public loc_74c1f9
.text segment byte public use32 'CODE'
_RpGeometryCreateSpace:
push esi
push edi
xor edi, edi
push edi
push edi
push edi
call near ptr _RpGeometryCreate
mov esi, eax
add esp, 0Ch
cmp esi, edi
je short loc_74c158
mov eax, dword ptr [esi + 05Ch]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 4], edi
mov dword ptr [eax + 8], edi
mov dword ptr [eax + 0Ch], edi
mov dword ptr [eax + 010h], ecx
loc_74c158:
push esi
call near ptr _Z16RpGeometryUnlockP10RpGeometry
add esp, 4
test eax, eax
jne near ptr loc_74c1f9
mov ax, word ptr [esi + 0Eh]
movsx edx, ax
dec edx
test edx, edx
jg short loc_74c1ef
mov eax, dword ptr [esi + 058h]
cmp eax, edi
je short loc_74c185
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_74c185:
mov ax, word ptr [esi + 0Eh]
or word ptr [esi + 0Ch], 0FFFh
mov word ptr [esi + 0Eh], ax
mov eax, dword ptr [esi + 054h]
cmp eax, edi
je short loc_74c1a6
push eax
call near ptr __rpMeshDestroy
add esp, 4
mov dword ptr [esi + 054h], edi
loc_74c1a6:
push esi
push offset _geometryTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 05Ch]
add esp, 8
cmp eax, edi
je short loc_74c1ce
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov dword ptr [esi + 05Ch], edi
loc_74c1ce:
lea edx, [esi + 020h]
push edx
call near ptr _Z27_rpMaterialListDeinitializeP14RpMaterialList
dec word ptr [esi + 0Eh]
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0138h]
add esp, 8
xor eax, eax
pop edi
pop esi
ret
loc_74c1ef:
dec eax
pop edi
mov word ptr [esi + 0Eh], ax
xor eax, eax
pop esi
ret
loc_74c1f9:
mov eax, esi
pop edi
pop esi
ret
db 090h,090h
.text ends
end
