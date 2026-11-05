.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z16RwTextureDestroyP9RwTexture:near
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern __rwPluginRegistryCopyObject:near
extern _defaultSurfaceProperties:byte
extern _materialTKList:byte
extern unk_8d62c0:byte
extern unk_8d62c4:byte
extern unk_c92514:byte
public _RpMaterialClone
public loc_74db24
public loc_74db26
public loc_74db60
public loc_74db87
public loc_74dbad
public loc_74dbb2
.text segment byte public use32 'CODE'
_RpMaterialClone:
push ecx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c92514]
push ebx
push esi
mov edx, dword ptr [ecx + eax*1]
push edi
push 030007h
push edx
call dword ptr [eax + 0144h]
mov esi, eax
add esp, 8
test esi, esi
je near ptr loc_74dbb2
mov al, 0FFh
lea edi, [esi + 0Ch]
mov byte ptr [esp + 0Ch], al
mov byte ptr [esp + 0Dh], al
mov byte ptr [esp + 0Eh], al
mov byte ptr [esp + 0Fh], al
mov eax, dword ptr [esp + 0Ch]
mov word ptr [esi + 018h], 1
mov dword ptr [esi + 4], eax
mov dword ptr [esi], 0
mov dword ptr [esi + 8], 0
mov edx, dword ptr ds:[_defaultSurfaceProperties]
mov ecx, edi
push esi
push offset _materialTKList
mov dword ptr [ecx], edx
mov eax, dword ptr ds:[unk_8d62c0]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr ds:[unk_8d62c4]
mov dword ptr [ecx + 8], edx
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
mov ebx, dword ptr [esp + 01Ch]
add esp, 8
push ebp
mov ebp, dword ptr [ebx]
test ebp, ebp
je short loc_74db26
mov edx, dword ptr [ebp + 054h]
inc edx
mov dword ptr [ebp + 054h], edx
mov eax, dword ptr [esi]
test eax, eax
je short loc_74db24
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
loc_74db24:
mov dword ptr [esi], ebp
loc_74db26:
mov eax, dword ptr [ebx + 4]
pop ebp
mov dword ptr [esi + 4], eax
mov ecx, dword ptr [ebx + 8]
lea eax, [ebx + 0Ch]
mov dword ptr [esi + 8], ecx
test eax, eax
je short loc_74db60
mov edx, dword ptr [eax]
push ebx
mov dword ptr [edi], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edi + 4], ecx
mov edx, dword ptr [eax + 8]
push esi
push offset _materialTKList
mov dword ptr [edi + 8], edx
call near ptr __rwPluginRegistryCopyObject
add esp, 0Ch
mov eax, esi
pop edi
pop esi
pop ebx
pop ecx
ret
loc_74db60:
mov ax, word ptr [esi + 018h]
db 066h,03Dh,01h,00h ; cmp ax, 1
jne short loc_74dbad
push esi
push offset _materialTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi]
add esp, 8
test eax, eax
je short loc_74db87
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
loc_74db87:
mov dword ptr [esi], 0
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c92514]
push esi
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebx
pop ecx
ret
loc_74dbad:
dec eax
mov word ptr [esi + 018h], ax
loc_74dbb2:
pop edi
pop esi
xor eax, eax
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
