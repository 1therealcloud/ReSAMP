.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _textureTKList:byte
extern unk_c97b4c:byte
public _Z15RwTextureCreateP8RwRaster
public loc_7f3816
.text segment byte public use32 'CODE'
_Z15RwTextureCreateP8RwRaster:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
push esi
push 030006h
mov edx, dword ptr [ecx + eax*1 + 8]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
xor eax, eax
add esp, 8
cmp esi, eax
je short loc_7f3816
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 050h], eax
mov dword ptr [esi], ecx
mov ecx, 1
push esi
mov byte ptr [esi + 051h], 011h
push offset _textureTKList
mov dword ptr [esi + 4], eax
mov byte ptr [esi + 010h], al
mov byte ptr [esi + 030h], al
mov dword ptr [esi + 054h], ecx
mov byte ptr [esi + 050h], cl
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
add esp, 8
loc_7f3816:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
