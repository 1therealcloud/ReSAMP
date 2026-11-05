.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rwPluginRegistryGetSize:near
extern __rwPluginRegistryWriteDataChunks:near
extern __rwStreamWriteVersionedChunkHeader:near
extern _textureTKList:byte
public _writeNativeTexture
public loc_804b9e
public loc_804bdc
public loc_804bff
public loc_804c1b
.text segment byte public use32 'CODE'
_writeNativeTexture:
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
xor ebx, ebx
push ebx
lea eax, [esp + 014h]
push edi
push eax
call dword ptr [ecx + 0ACh]
add esp, 0Ch
test eax, eax
jne short loc_804b9e
mov edx, dword ptr [esp + 014h]
pop edi
pop esi
mov dword ptr [edx + 4], ebx
pop ebx
ret
loc_804b9e:
push edi
push offset _textureTKList
call near ptr __rwPluginRegistryGetSize
mov ecx, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 01Ch]
push 0FFFFh
push 036003h
mov edx, dword ptr [esi]
lea eax, [ecx + eax*1 + 0Ch]
push eax
push 015h
push edx
mov dword ptr [esp + 02Ch], eax
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 01Ch
test eax, eax
jne short loc_804bdc
mov dword ptr [esi + 4], ebx
pop edi
pop esi
pop ebx
ret
loc_804bdc:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esi]
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
push edi
push ecx
call dword ptr [edx + 0B4h]
add esp, 0Ch
test eax, eax
jne short loc_804bff
mov dword ptr [esi + 4], ebx
pop edi
pop esi
pop ebx
ret
loc_804bff:
mov eax, dword ptr [esi]
push edi
push eax
push offset _textureTKList
call near ptr __rwPluginRegistryWriteDataChunks
add esp, 0Ch
test eax, eax
jne short loc_804c1b
mov dword ptr [esi + 4], ebx
pop edi
pop esi
pop ebx
ret
loc_804c1b:
mov eax, edi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
