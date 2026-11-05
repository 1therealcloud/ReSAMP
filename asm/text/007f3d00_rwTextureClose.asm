.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern _Z16RwTextureDestroyP9RwTexture:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _texDictTKList:byte
extern unk_c97b4c:byte
extern unk_c97b50:byte
extern unk_c97b78:byte
public __rwTextureClose
public loc_7f3d46
public loc_7f3d71
public loc_7f3d80
public loc_7f3d88
public loc_7f3d93
public loc_7f3dac
public loc_7f3def
public loc_7f3e1d
public loc_7f3e43
.text segment byte public use32 'CODE'
__rwTextureClose:
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c97b4c]
push ebp
xor ebp, ebp
mov eax, dword ptr [eax + edx*1 + 024h]
cmp eax, ebp
je short loc_7f3d46
push eax
call dword ptr [edx + 0138h]
mov ecx, dword ptr ds:[unk_c97b4c]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 4
mov dword ptr [ecx + edx*1 + 024h], ebp
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
mov word ptr [ecx + eax*1 + 028h], bp
mov edx, dword ptr ds:[_RwEngineInstance]
loc_7f3d46:
mov eax, dword ptr ds:[unk_c97b4c]
push esi
add eax, edx
push edi
cmp dword ptr [eax + 8], ebp
je near ptr loc_7f3def
cmp dword ptr [eax + 0Ch], ebp
je near ptr loc_7f3def
mov ecx, dword ptr [eax]
cmp ecx, eax
je near ptr loc_7f3def
mov esi, dword ptr ds:[unk_c97b78]
loc_7f3d71:
lea edi, [ecx - 010h]
cmp edi, esi
je short loc_7f3d80
mov ecx, dword ptr [ecx]
cmp ecx, eax
jne short loc_7f3d71
jmp short loc_7f3def
loc_7f3d80:
cmp dword ptr [eax + 010h], esi
jne short loc_7f3d88
mov dword ptr [eax + 010h], ebp
loc_7f3d88:
mov eax, dword ptr [esi + 8]
push ebx
lea ebx, [esi + 8]
cmp eax, ebx
je short loc_7f3dac
loc_7f3d93:
mov edi, dword ptr [eax]
add eax, -8
push ebp
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 8
test eax, eax
je short loc_7f3dac
cmp edi, ebx
mov eax, edi
jne short loc_7f3d93
loc_7f3dac:
push esi
push offset _texDictTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 010h]
push esi
mov dword ptr [ecx], edx
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [eax + 4], ecx
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97b4c]
mov ecx, dword ptr [edx + eax*1 + 0Ch]
push ecx
call dword ptr [eax + 0148h]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 010h
mov dword ptr ds:[unk_c97b78], ebp
pop ebx
loc_7f3def:
mov eax, dword ptr ds:[unk_c97b4c]
pop edi
pop esi
mov eax, dword ptr [eax + edx*1 + 8]
cmp eax, ebp
je short loc_7f3e1d
push eax
call near ptr _RwFreeListDestroy
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97b4c]
add esp, 4
mov dword ptr [edx + ecx*1 + 8], ebp
mov edx, dword ptr ds:[_RwEngineInstance]
loc_7f3e1d:
mov eax, dword ptr ds:[unk_c97b4c]
mov edx, dword ptr [eax + edx*1 + 0Ch]
cmp edx, ebp
je short loc_7f3e43
push edx
call near ptr _RwFreeListDestroy
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97b4c]
add esp, 4
mov dword ptr [edx + ecx*1 + 0Ch], ebp
loc_7f3e43:
mov eax, dword ptr ds:[unk_c97b50]
pop ebp
dec eax
mov dword ptr ds:[unk_c97b50], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
