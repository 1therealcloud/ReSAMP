.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z21RwTexDictionaryCreatev:near
extern _Z22RwTexDictionaryDestroyP15RwTexDictionary:near
extern _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i:near
extern _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture:near
extern _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_:near
extern _Z8_rwerroriz:near
extern __rwPluginRegistryReadDataChunks:near
extern _destroyTexture:near
extern _texDictTKList:byte
extern _textureTKList:byte
public _RwTexDictionaryStreamRead
public loc_804ce1
public loc_804cfc
public loc_804d8b
public loc_804da3
public loc_804dc1
public loc_804dff
public loc_804e07
public loc_804e2a
.text segment byte public use32 'CODE'
_RwTexDictionaryStreamRead:
sub esp, 018h
lea eax, [esp + 8]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push esi
push edi
mov edi, dword ptr [esp + 024h]
push eax
push ecx
push 1
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_804e2a
mov eax, dword ptr [esp + 010h]
cmp eax, 034000h
jb near ptr loc_804e07
cmp eax, 036003h
ja near ptr loc_804e07
mov eax, dword ptr [esp + 8]
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esp + 024h]
push eax
push ecx
push edi
lea esi, [edx + 010h]
mov dword ptr [esp + 030h], 0
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 014h]
add esp, 0Ch
cmp eax, ecx
jne near ptr loc_804e2a
push 0
lea edx, [esp + 010h]
push 0
push edx
push 016h
push esi
mov dword ptr [esp + 020h], 0
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
mov eax, dword ptr [esp + 020h]
add esp, 014h
and eax, 0FFh
test ax, ax
mov dword ptr [esp + 0Ch], eax
je short loc_804ce1
mov cx, word ptr [esp + 026h]
test cx, cx
je short loc_804ce1
cmp ax, cx
jne near ptr loc_804e2a
loc_804ce1:
call near ptr _Z21RwTexDictionaryCreatev
mov esi, eax
test esi, esi
je near ptr loc_804e2a
cmp word ptr [esp + 024h], 0
je near ptr loc_804d8b
loc_804cfc:
dec word ptr [esp + 024h]
lea eax, [esp + 010h]
lea ecx, [esp + 8]
push eax
push ecx
push 015h
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_804da3
mov eax, dword ptr [esp + 010h]
cmp eax, 034000h
jb near ptr loc_804dc1
cmp eax, 036003h
ja near ptr loc_804dc1
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esp + 014h]
push edx
push eax
push edi
call dword ptr [ecx + 0B0h]
add esp, 0Ch
test eax, eax
je short loc_804da3
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_804da3
push eax
push edi
push offset _textureTKList
call near ptr __rwPluginRegistryReadDataChunks
add esp, 0Ch
test eax, eax
je short loc_804da3
mov edx, dword ptr [esp + 014h]
push edx
push esi
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
add esp, 8
cmp word ptr [esp + 024h], 0
jne near ptr loc_804cfc
loc_804d8b:
dec word ptr [esp + 024h]
push esi
push edi
push offset _texDictTKList
call near ptr __rwPluginRegistryReadDataChunks
add esp, 0Ch
test eax, eax
jne short loc_804dff
loc_804da3:
push 0
push offset _destroyTexture
push esi
call near ptr _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
push esi
call near ptr _Z22RwTexDictionaryDestroyP15RwTexDictionary
add esp, 010h
xor eax, eax
pop edi
pop esi
add esp, 018h
ret
loc_804dc1:
push 0
push offset _destroyTexture
push esi
call near ptr _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
push esi
call near ptr _Z22RwTexDictionaryDestroyP15RwTexDictionary
push 080000004h
mov dword ptr [esp + 02Ch], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 030h], eax
lea eax, [esp + 02Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 018h
xor eax, eax
pop edi
pop esi
add esp, 018h
ret
loc_804dff:
mov eax, esi
pop edi
pop esi
add esp, 018h
ret
loc_804e07:
push 080000004h
mov dword ptr [esp + 01Ch], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 020h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_804e2a:
pop edi
xor eax, eax
pop esi
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
