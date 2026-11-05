.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicGetWorld:near
extern _RpGeometryDestroy:near
extern _RpGeometryStreamRead:near
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z14RpAtomicCreatev:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z17_rpGeometryAddRefP10RpGeometry:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _Z8_rwerroriz:near
extern __rwObjectHasFrameReleaseFrame:near
extern __rwPluginRegistryInvokeRights:near
extern __rwPluginRegistryReadDataChunks:near
extern _atomicTKList:byte
extern atomicRightsPlugin:byte
extern atomicRightsValue:byte
extern unk_c924ac:byte
public _ClumpAtomicStreamRead
public loc_74b0d9
public loc_74b115
public loc_74b13f
public loc_74b14f
public loc_74b175
public loc_74b19c
public loc_74b1de
public loc_74b1fc
public loc_74b22c
public loc_74b275
public loc_74b293
public loc_74b2d2
public loc_74b2d6
public loc_74b2dc
public loc_74b2df
public loc_74b2fe
public loc_74b32b
public loc_74b34a
public loc_74b354
public loc_74b372
public loc_74b3a2
public loc_74b3eb
public loc_74b3f0
public loc_74b40e
.text segment byte public use32 'CODE'
_ClumpAtomicStreamRead:
sub esp, 020h
db 08Dh,044h,024h,00h ; lea eax, [esp]
lea ecx, [esp + 4]
push ebx
mov ebx, dword ptr [esp + 028h]
push ebp
push esi
push edi
push eax
push ecx
push 1
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_74b2fe
mov eax, dword ptr [esp + 010h]
cmp eax, 034000h
jb near ptr loc_74b3eb
cmp eax, 036003h
ja near ptr loc_74b3eb
mov ecx, dword ptr [esp + 014h]
xor eax, eax
mov dword ptr [esp + 020h], eax
lea edx, [esp + 020h]
mov dword ptr [esp + 024h], eax
push ecx
mov dword ptr [esp + 02Ch], eax
push edx
push ebx
mov dword ptr [esp + 038h], eax
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 020h]
add esp, 0Ch
cmp ecx, eax
je short loc_74b0d9
push 08000001Ah
jmp near ptr loc_74b3f0
loc_74b0d9:
call near ptr _Z14RpAtomicCreatev
mov esi, eax
xor ebp, ebp
cmp esi, ebp
je near ptr loc_74b40e
mov cl, byte ptr [esp + 028h]
mov eax, dword ptr [esp + 038h]
mov byte ptr [esi + 2], cl
cmp dword ptr [eax + 4], ebp
je short loc_74b115
mov edx, dword ptr [eax]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [edx + eax*4]
push ecx
push esi
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
mov al, byte ptr [esi + 3]
add esp, 8
or al, 1
mov byte ptr [esi + 3], al
loc_74b115:
mov eax, dword ptr [esp + 03Ch]
cmp dword ptr [eax + 4], ebp
je short loc_74b19c
mov edx, dword ptr [eax]
mov eax, dword ptr [esp + 024h]
mov edi, dword ptr [edx + eax*4]
mov eax, dword ptr [esi + 018h]
cmp edi, eax
je near ptr loc_74b2df
cmp edi, ebp
je short loc_74b13f
push edi
call near ptr _Z17_rpGeometryAddRefP10RpGeometry
add esp, 4
loc_74b13f:
mov eax, dword ptr [esi + 018h]
cmp eax, ebp
je short loc_74b14f
push eax
call near ptr _RpGeometryDestroy
add esp, 4
loc_74b14f:
cmp edi, ebp
mov dword ptr [esi + 018h], edi
je short loc_74b175
mov ecx, dword ptr [edi + 05Ch]
lea edx, [esi + 01Ch]
add ecx, 4
mov eax, dword ptr [ecx]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [ecx + 8]
mov dword ptr [edx + 8], eax
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ecx
loc_74b175:
mov edi, dword ptr [esi + 4]
cmp edi, ebp
je near ptr loc_74b2df
push esi
call near ptr _RpAtomicGetWorld
add esp, 4
test eax, eax
je near ptr loc_74b2df
push edi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
jmp near ptr loc_74b2dc
loc_74b19c:
lea edx, [esp + 010h]
push edx
push ebp
push 0Fh
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_74b1de
mov eax, dword ptr [esp + 010h]
cmp eax, 034000h
jb near ptr loc_74b354
cmp eax, 036003h
ja near ptr loc_74b354
push ebx
call near ptr _RpGeometryStreamRead
mov edi, eax
add esp, 4
cmp edi, ebp
jne near ptr loc_74b275
loc_74b1de:
push esi
push offset _atomicTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 014h]
add esp, 8
cmp eax, ebp
je short loc_74b1fc
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_74b1fc:
mov eax, dword ptr [esi + 018h]
cmp eax, ebp
je short loc_74b22c
push eax
call near ptr _RpGeometryDestroy
mov edi, dword ptr [esi + 4]
add esp, 4
cmp edi, ebp
mov dword ptr [esi + 018h], ebp
je short loc_74b22c
push esi
call near ptr _RpAtomicGetWorld
add esp, 4
test eax, eax
je short loc_74b22c
push edi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_74b22c:
push esi
call near ptr __rwObjectHasFrameReleaseFrame
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c924ac]
push esi
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
push 08000001Ah
mov dword ptr [esp + 028h], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 02Ch], eax
lea eax, [esp + 028h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 014h
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_74b275:
cmp edi, dword ptr [esi + 018h]
je short loc_74b2d6
push edi
call near ptr _Z17_rpGeometryAddRefP10RpGeometry
mov eax, dword ptr [esi + 018h]
add esp, 4
cmp eax, ebp
je short loc_74b293
push eax
call near ptr _RpGeometryDestroy
add esp, 4
loc_74b293:
mov dword ptr [esi + 018h], edi
mov ecx, dword ptr [edi + 05Ch]
add ecx, 4
lea edx, [esi + 01Ch]
mov ebx, dword ptr [esi + 4]
mov eax, dword ptr [ecx]
cmp ebx, ebp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [ecx + 8]
mov dword ptr [edx + 8], eax
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ecx
je short loc_74b2d2
push esi
call near ptr _RpAtomicGetWorld
add esp, 4
test eax, eax
je short loc_74b2d2
push ebx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_74b2d2:
mov ebx, dword ptr [esp + 034h]
loc_74b2d6:
push edi
call near ptr _RpGeometryDestroy
loc_74b2dc:
add esp, 4
loc_74b2df:
push esi
push ebx
push offset _atomicTKList
mov dword ptr ds:[atomicRightsPlugin], ebp
mov dword ptr ds:[atomicRightsValue], ebp
call near ptr __rwPluginRegistryReadDataChunks
add esp, 0Ch
test eax, eax
jne short loc_74b32b
loc_74b2fe:
push 08000001Ah
mov dword ptr [esp + 01Ch], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 01Ch]
mov dword ptr [esp + 020h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_74b32b:
mov eax, dword ptr ds:[atomicRightsPlugin]
cmp eax, ebp
je short loc_74b34a
mov ecx, dword ptr ds:[atomicRightsValue]
push ecx
push esi
push eax
push offset _atomicTKList
call near ptr __rwPluginRegistryInvokeRights
add esp, 010h
loc_74b34a:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_74b354:
push esi
push offset _atomicTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 014h]
add esp, 8
cmp eax, ebp
je short loc_74b372
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_74b372:
mov eax, dword ptr [esi + 018h]
cmp eax, ebp
je short loc_74b3a2
push eax
call near ptr _RpGeometryDestroy
mov edi, dword ptr [esi + 4]
add esp, 4
cmp edi, ebp
mov dword ptr [esi + 018h], ebp
je short loc_74b3a2
push esi
call near ptr _RpAtomicGetWorld
add esp, 4
test eax, eax
je short loc_74b3a2
push edi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_74b3a2:
push esi
call near ptr __rwObjectHasFrameReleaseFrame
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c924ac]
push esi
mov ecx, dword ptr [edx + eax*1]
push ecx
call dword ptr [eax + 0148h]
push 080000004h
mov dword ptr [esp + 028h], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 028h]
mov dword ptr [esp + 02Ch], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 014h
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_74b3eb:
push 080000004h
loc_74b3f0:
mov dword ptr [esp + 01Ch], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 020h], eax
lea eax, [esp + 01Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_74b40e:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
