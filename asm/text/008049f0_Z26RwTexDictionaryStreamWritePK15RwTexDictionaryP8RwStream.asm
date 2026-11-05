.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i:near
extern _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_:near
extern __rwPluginRegistryGetSize:near
extern __rwPluginRegistryWriteDataChunks:near
extern __rwStreamWriteVersionedChunkHeader:near
extern _addNativeTextureSize:near
extern _countTexturesInDictionary:near
extern _texDictTKList:byte
extern _writeNativeTexture:near
public _Z26RwTexDictionaryStreamWritePK15RwTexDictionaryP8RwStream
public loc_804a47
public loc_804a50
public loc_804a75
public loc_804a97
public loc_804acd
public loc_804b0a
public loc_804b41
public loc_804b4a
.text segment byte public use32 'CODE'
_Z26RwTexDictionaryStreamWritePK15RwTexDictionaryP8RwStream:
sub esp, 014h
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push esi
lea ecx, [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 024h]
push ecx
push offset _addNativeTextureSize
push edi
lea ebx, [eax + 010h]
mov dword ptr [esp + 01Ch], 010h
mov dword ptr [esp + 020h], 1
call near ptr _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
mov eax, dword ptr [esp + 020h]
add esp, 0Ch
test eax, eax
je short loc_804a47
push edi
push offset _texDictTKList
call near ptr __rwPluginRegistryGetSize
mov edx, dword ptr [esp + 018h]
add esp, 8
lea eax, [edx + eax*1 + 0Ch]
test eax, eax
jne short loc_804a50
loc_804a47:
pop edi
pop esi
xor eax, eax
pop ebx
add esp, 014h
ret
loc_804a50:
mov esi, dword ptr [esp + 028h]
push 0FFFFh
push 036003h
push eax
push 016h
push esi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_804a75
pop edi
pop esi
pop ebx
add esp, 014h
ret
loc_804a75:
push 0FFFFh
push 036003h
push 4
push 1
push esi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_804a97
pop edi
pop esi
pop ebx
add esp, 014h
ret
loc_804a97:
lea eax, [esp + 0Ch]
mov dword ptr [esp + 0Ch], 0
push eax
push offset _countTexturesInDictionary
push edi
mov word ptr [esp + 030h], 0
call near ptr _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
mov eax, dword ptr [esp + 018h]
add esp, 0Ch
cmp eax, 010000h
jb short loc_804acd
pop edi
pop esi
xor eax, eax
pop ebx
add esp, 014h
ret
loc_804acd:
push 0
lea ecx, [esp + 02Ah]
push 0
push ecx
push 016h
push ebx
mov word ptr [esp + 038h], ax
mov word ptr [esp + 03Ah], 0
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
and byte ptr [esp + 03Bh], 0
lea edx, [esp + 038h]
push 4
push edx
push esi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 020h
test eax, eax
jne short loc_804b0a
pop edi
pop esi
pop ebx
add esp, 014h
ret
loc_804b0a:
lea eax, [esp + 018h]
mov dword ptr [esp + 018h], esi
push eax
push offset _writeNativeTexture
push edi
mov dword ptr [esp + 028h], 1
call near ptr _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
push edi
push esi
push offset _texDictTKList
call near ptr __rwPluginRegistryWriteDataChunks
add esp, 018h
test eax, eax
je short loc_804b41
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jne short loc_804b4a
loc_804b41:
pop edi
pop esi
xor eax, eax
pop ebx
add esp, 014h
ret
loc_804b4a:
mov eax, edi
pop edi
pop esi
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
