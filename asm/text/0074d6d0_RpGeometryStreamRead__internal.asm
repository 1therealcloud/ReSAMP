.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z27_rpMaterialListDeinitializeP14RpMaterialList:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern __rpMeshDestroy:near
extern _geometryTKList:byte
public _RpGeometryStreamRead__internal?
public loc_74d6f6
public loc_74d721
.text segment byte public use32 'CODE'
_RpGeometryStreamRead__internal?:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 054h]
inc word ptr [esi + 0Eh]
or word ptr [esi + 0Ch], 0FFFh
test eax, eax
je short loc_74d6f6
push eax
call near ptr __rpMeshDestroy
add esp, 4
mov dword ptr [esi + 054h], 0
loc_74d6f6:
push esi
push offset _geometryTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 05Ch]
add esp, 8
test eax, eax
je short loc_74d721
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr [esi + 05Ch], 0
loc_74d721:
lea ecx, [esi + 020h]
push ecx
call near ptr _Z27_rpMaterialListDeinitializeP14RpMaterialList
dec word ptr [esi + 0Eh]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0138h]
add esp, 8
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
