.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern _Z27_rpMaterialListDeinitializeP14RpMaterialList:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern __rpMeshDestroy:near
extern _geometryTKList:byte
public _RpGeometryDestroy
public loc_74cce5
public loc_74cd0a
public loc_74cd35
public loc_74cd59
.text segment byte public use32 'CODE'
_RpGeometryDestroy:
push esi
mov esi, dword ptr [esp + 8]
mov ax, word ptr [esi + 0Eh]
movsx ecx, ax
dec ecx
test ecx, ecx
jg near ptr loc_74cd59
mov eax, dword ptr [esi + 058h]
test eax, eax
je short loc_74cce5
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_74cce5:
mov eax, dword ptr [esi + 054h]
mov dx, word ptr [esi + 0Eh]
or word ptr [esi + 0Ch], 0FFFh
mov word ptr [esi + 0Eh], dx
test eax, eax
je short loc_74cd0a
push eax
call near ptr __rpMeshDestroy
add esp, 4
mov dword ptr [esi + 054h], 0
loc_74cd0a:
push esi
push offset _geometryTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 05Ch]
add esp, 8
test eax, eax
je short loc_74cd35
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr [esi + 05Ch], 0
loc_74cd35:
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
loc_74cd59:
dec eax
mov word ptr [esi + 0Eh], ax
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
