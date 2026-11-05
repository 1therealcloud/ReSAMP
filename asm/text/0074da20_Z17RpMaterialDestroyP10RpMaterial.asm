.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z16RwTextureDestroyP9RwTexture:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _materialTKList:byte
extern unk_c92514:byte
public _Z17RpMaterialDestroyP10RpMaterial
public loc_74da4c
public loc_74da72
.text segment byte public use32 'CODE'
_Z17RpMaterialDestroyP10RpMaterial:
push esi
mov esi, dword ptr [esp + 8]
mov ax, word ptr [esi + 018h]
db 066h,03Dh,01h,00h ; cmp ax, 1
jne short loc_74da72
push esi
push offset _materialTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi]
add esp, 8
test eax, eax
je short loc_74da4c
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
loc_74da4c:
mov dword ptr [esi], 0
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c92514]
push esi
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
mov eax, 1
pop esi
ret
loc_74da72:
dec eax
mov word ptr [esi + 018h], ax
mov eax, 1
pop esi
ret
db 090h,090h
.text ends
end
