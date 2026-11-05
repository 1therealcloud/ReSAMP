.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z16RwTextureDestroyP9RwTexture:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _texDictTKList:byte
extern unk_c97b4c:byte
public _Z22RwTexDictionaryDestroyP15RwTexDictionary
public loc_7f36c2
public loc_7f36cc
public loc_7f36e6
.text segment byte public use32 'CODE'
_Z22RwTexDictionaryDestroyP15RwTexDictionary:
mov eax, dword ptr ds:[unk_c97b4c]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
mov ebx, dword ptr [esp + 8]
mov edx, dword ptr [eax + ecx*1 + 010h]
push esi
cmp edx, ebx
push edi
jne short loc_7f36c2
mov dword ptr [eax + ecx*1 + 010h], 0
loc_7f36c2:
mov eax, dword ptr [ebx + 8]
lea edi, [ebx + 8]
cmp eax, edi
je short loc_7f36e6
loc_7f36cc:
mov esi, dword ptr [eax]
add eax, -8
push 0
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 8
test eax, eax
je short loc_7f36e6
cmp esi, edi
mov eax, esi
jne short loc_7f36cc
loc_7f36e6:
push ebx
push offset _texDictTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [ebx + 014h]
mov ecx, dword ptr [ebx + 010h]
push ebx
mov dword ptr [eax], ecx
mov edx, dword ptr [ebx + 010h]
mov eax, dword ptr [ebx + 014h]
mov dword ptr [edx + 4], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
mov edx, dword ptr [ecx + eax*1 + 0Ch]
push edx
call dword ptr [eax + 0148h]
add esp, 010h
mov eax, 1
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
