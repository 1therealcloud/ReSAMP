.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z16RwTextureDestroyP9RwTexture:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z19RwTextureStreamReadP8RwStream:near
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _Z8_rwerroriz:near
extern __rwPluginRegistryInvokeRights:near
extern __rwPluginRegistryReadDataChunks:near
extern _defaultSurfaceProperties:byte
extern _materialTKList:byte
extern materialRightsPlugin:byte
extern materialRightsValue:byte
extern unk_8d62c0:byte
extern unk_8d62c4:byte
extern unk_c92514:byte
public _RpMaterialStreamRead
public loc_74de8a
public loc_74deb2
public loc_74ded7
public loc_74df2d
public loc_74df55
public loc_74df7c
public loc_74df9b
public loc_74dfbe
public loc_74dfc7
public loc_74dfce
public loc_74dfdc
public loc_74dffb
.text segment byte public use32 'CODE'
_RpMaterialStreamRead:
sub esp, 02Ch
db 08Dh,044h,024h,00h ; lea eax, [esp]
lea ecx, [esp + 4]
push ebx
mov ebx, dword ptr [esp + 034h]
push esi
push edi
push eax
push ecx
push 1
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_74dfbe
mov eax, dword ptr [esp + 0Ch]
cmp eax, 034000h
jb near ptr loc_74df9b
cmp eax, 036003h
ja near ptr loc_74df9b
mov edx, dword ptr [esp + 010h]
mov ecx, 7
xor eax, eax
lea edi, [esp + 01Ch]
rep stosd
lea eax, [esp + 01Ch]
push edx
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 01Ch]
add esp, 0Ch
cmp eax, ecx
jne near ptr loc_74dfbe
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c92514]
push 030007h
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
add esp, 8
test esi, esi
je near ptr loc_74dfbe
mov al, 0FFh
lea edi, [esi + 0Ch]
mov byte ptr [esp + 03Ch], al
mov byte ptr [esp + 03Dh], al
mov byte ptr [esp + 03Eh], al
mov byte ptr [esp + 03Fh], al
mov eax, dword ptr [esp + 03Ch]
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
mov eax, dword ptr [esp + 028h]
add esp, 8
mov dword ptr [esi + 4], eax
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [edi], ecx
mov edx, dword ptr [esp + 030h]
mov dword ptr [edi + 4], edx
mov eax, dword ptr [esp + 034h]
mov dword ptr [edi + 8], eax
mov dword ptr [esi], 0
mov eax, dword ptr [esp + 028h]
test eax, eax
je near ptr loc_74ded7
lea ecx, [esp + 0Ch]
push ecx
push 0
push 6
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_74deb2
mov ax, word ptr [esi + 018h]
db 066h,03Dh,01h,00h ; cmp ax, 1
jne near ptr loc_74dfce
push esi
push offset _materialTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi]
add esp, 8
test eax, eax
je short loc_74de8a
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
loc_74de8a:
mov dword ptr [esi], 0
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c92514]
push esi
mov ecx, dword ptr [edx + eax*1]
push ecx
call dword ptr [eax + 0148h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebx
add esp, 02Ch
ret
loc_74deb2:
mov eax, dword ptr [esp + 0Ch]
cmp eax, 034000h
jb near ptr loc_74df55
cmp eax, 036003h
ja near ptr loc_74df55
push ebx
call near ptr _Z19RwTextureStreamReadP8RwStream
add esp, 4
mov dword ptr [esi], eax
loc_74ded7:
push esi
push ebx
push offset _materialTKList
mov dword ptr ds:[materialRightsPlugin], 0
mov dword ptr ds:[materialRightsValue], 0
call near ptr __rwPluginRegistryReadDataChunks
add esp, 0Ch
test eax, eax
jne near ptr loc_74dfdc
mov ax, word ptr [esi + 018h]
db 066h,03Dh,01h,00h ; cmp ax, 1
jne near ptr loc_74dfce
push esi
push offset _materialTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi]
add esp, 8
test eax, eax
je short loc_74df2d
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
loc_74df2d:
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
add esp, 02Ch
ret
loc_74df55:
mov ax, word ptr [esi + 018h]
db 066h,03Dh,01h,00h ; cmp ax, 1
jne short loc_74dfc7
push esi
push offset _materialTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi]
add esp, 8
test eax, eax
je short loc_74df7c
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
loc_74df7c:
mov dword ptr [esi], 0
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c92514]
push esi
mov ecx, dword ptr [edx + eax*1]
push ecx
call dword ptr [eax + 0148h]
add esp, 8
loc_74df9b:
push 080000004h
mov dword ptr [esp + 018h], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 018h]
mov dword ptr [esp + 01Ch], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_74dfbe:
pop edi
pop esi
xor eax, eax
pop ebx
add esp, 02Ch
ret
loc_74dfc7:
dec eax
mov word ptr [esi + 018h], ax
jmp short loc_74df9b
loc_74dfce:
dec eax
pop edi
mov word ptr [esi + 018h], ax
pop esi
xor eax, eax
pop ebx
add esp, 02Ch
ret
loc_74dfdc:
mov eax, dword ptr ds:[materialRightsPlugin]
test eax, eax
je short loc_74dffb
mov ecx, dword ptr ds:[materialRightsValue]
push ecx
push esi
push eax
push offset _materialTKList
call near ptr __rwPluginRegistryInvokeRights
add esp, 010h
loc_74dffb:
mov eax, esi
pop edi
pop esi
pop ebx
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
