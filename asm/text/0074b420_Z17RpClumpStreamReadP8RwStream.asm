.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ClumpAtomicStreamRead:near
extern _DestroyClumpAtomic:near
extern _DestroyClumpCamera:near
extern _DestroyClumpLight:near
extern _GeometryArrayDestroy:near
extern _RpClumpForAllCameras:near
extern _RpClumpForAllLights:near
extern _RpGeometryDestroy:near
extern _RpGeometryStreamRead:near
extern _RpLightStreamRead:near
extern _RwCameraStreamRead:near
extern _RwEngineInstance:byte
extern _RwFrameDestroyHierarchy:near
extern _RwStreamReadInt32:near
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z13RpClumpCreatev:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _Z8_rwerroriz:near
extern __rwFrameListDeinitialize:near
extern __rwFrameListStreamRead:near
extern __rwPluginRegistryReadDataChunks:near
extern _clumpTKList:byte
extern unk_c924ac:byte
extern unk_c924d8:byte
extern unk_c924dc:byte
public _Z17RpClumpStreamReadP8RwStream
public loc_74b471
public loc_74b4cd
public loc_74b50f
public loc_74b527
public loc_74b554
public loc_74b598
public loc_74b5c6
public loc_74b5de
public loc_74b60b
public loc_74b64f
public loc_74b693
public loc_74b6b4
public loc_74b766
public loc_74b76a
public loc_74b76e
public loc_74b7d2
public loc_74b7de
public loc_74b82d
public loc_74b86d
public loc_74b877
public loc_74b890
public loc_74b8b9
public loc_74b8cb
public loc_74b8dd
public loc_74b901
public loc_74b90b
public loc_74b968
public loc_74b976
public loc_74ba15
public loc_74ba23
public loc_74ba41
public loc_74ba4f
public loc_74ba6d
public loc_74ba7b
public loc_74bb1c
public loc_74bb26
public loc_74bb3f
public loc_74bb5e
public loc_74bbb2
public loc_74bbbc
public loc_74bbd5
public loc_74bbf5
public loc_74bc44
public loc_74bc88
public loc_74bc92
public loc_74bcb5
.text segment byte public use32 'CODE'
_Z17RpClumpStreamReadP8RwStream:
sub esp, 044h
lea eax, [esp + 4]
lea ecx, [esp + 0Ch]
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 058h]
push eax
push ecx
push 1
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_74b471
push 08000001Ah
mov dword ptr [esp + 034h], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 034h]
mov dword ptr [esp + 038h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 044h
ret
loc_74b471:
mov eax, dword ptr [esp + 014h]
cmp eax, 034000h
jb near ptr loc_74bc92
cmp eax, 036003h
ja near ptr loc_74bc92
lea eax, [esp + 048h]
push 0Ch
push eax
push edi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 0Ch
je short loc_74b4cd
push 08000001Ah
mov dword ptr [esp + 024h], 2
call near ptr _Z8_rwerroriz
lea ecx, [esp + 024h]
mov dword ptr [esp + 028h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 044h
ret
loc_74b4cd:
call near ptr _Z13RpClumpCreatev
mov esi, eax
xor ebx, ebx
cmp esi, ebx
je near ptr loc_74bcb5
lea edx, [esp + 018h]
push edx
push ebx
push 0Eh
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne near ptr loc_74b598
push esi
push offset _clumpTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 8]
lea ebp, [esi + 8]
add esp, 8
cmp eax, ebp
je short loc_74b527
loc_74b50f:
mov ebx, dword ptr [eax]
lea edi, [eax - 040h]
push edi
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 4
test edi, edi
je short loc_74b527
cmp ebx, ebp
mov eax, ebx
jne short loc_74b50f
loc_74b527:
push 0
push offset _DestroyClumpLight
push esi
call near ptr _RpClumpForAllLights
push 0
push offset _DestroyClumpCamera
push esi
call near ptr _RpClumpForAllCameras
mov eax, dword ptr [esi + 4]
add esp, 018h
test eax, eax
je short loc_74b554
push eax
call near ptr _RwFrameDestroyHierarchy
add esp, 4
loc_74b554:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c924ac]
push esi
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0148h]
push 08000001Ah
mov dword ptr [esp + 02Ch], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 030h], eax
lea eax, [esp + 02Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 010h
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 044h
ret
loc_74b598:
lea ecx, [esp + 030h]
push ecx
push edi
call near ptr __rwFrameListStreamRead
add esp, 8
test eax, eax
jne near ptr loc_74b64f
push esi
push offset _clumpTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 8]
lea ebp, [esi + 8]
add esp, 8
cmp eax, ebp
je short loc_74b5de
loc_74b5c6:
mov ebx, dword ptr [eax]
lea edi, [eax - 040h]
push edi
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 4
test edi, edi
je short loc_74b5de
cmp ebx, ebp
mov eax, ebx
jne short loc_74b5c6
loc_74b5de:
push 0
push offset _DestroyClumpLight
push esi
call near ptr _RpClumpForAllLights
push 0
push offset _DestroyClumpCamera
push esi
call near ptr _RpClumpForAllCameras
mov eax, dword ptr [esi + 4]
add esp, 018h
test eax, eax
je short loc_74b60b
push eax
call near ptr _RwFrameDestroyHierarchy
add esp, 4
loc_74b60b:
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c924ac]
push esi
mov ecx, dword ptr [edx + eax*1 + 4]
push ecx
call dword ptr [eax + 0148h]
push 08000001Ah
mov dword ptr [esp + 02Ch], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 02Ch]
mov dword ptr [esp + 030h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 010h
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 044h
ret
loc_74b64f:
mov eax, dword ptr [esp + 030h]
lea edx, [esp + 018h]
push edx
push ebx
mov ecx, dword ptr [eax]
push 01Ah
push edi
mov dword ptr [esi + 4], ecx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_74b6b4
lea eax, [esp + 030h]
push eax
call near ptr __rwFrameListDeinitialize
push esi
push offset _clumpTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 8]
lea ebp, [esi + 8]
add esp, 0Ch
cmp eax, ebp
je near ptr loc_74b527
loc_74b693:
mov ebx, dword ptr [eax]
lea edi, [eax - 040h]
push edi
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 4
test edi, edi
je near ptr loc_74b527
cmp ebx, ebp
mov eax, ebx
jne short loc_74b693
jmp near ptr loc_74b527
loc_74b6b4:
lea ecx, [esp + 010h]
lea edx, [esp + 020h]
push ecx
push edx
push 1
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
mov ebp, 2
test eax, eax
je near ptr loc_74b7de
mov eax, dword ptr [esp + 010h]
cmp eax, 034000h
jb near ptr loc_74b8dd
cmp eax, 036003h
ja near ptr loc_74b8dd
lea eax, [esp + 058h]
push 4
push eax
push edi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 4
jne near ptr loc_74b7de
mov eax, dword ptr [esp + 058h]
mov dword ptr [esp + 02Ch], ebx
cmp eax, ebx
jle short loc_74b766
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [eax*4]
push 03000Fh
push ecx
call dword ptr [edx + 0134h]
add esp, 8
mov dword ptr [esp + 028h], eax
cmp eax, ebx
mov eax, dword ptr [esp + 058h]
jne short loc_74b76a
lea ecx, [eax*4]
mov dword ptr [esp + 038h], ebp
push ecx
push 080000013h
call near ptr _Z8_rwerroriz
lea edx, [esp + 040h]
mov dword ptr [esp + 044h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
jmp short loc_74b7de
loc_74b766:
mov dword ptr [esp + 028h], ebx
loc_74b76a:
test eax, eax
jle short loc_74b7d2
loc_74b76e:
lea eax, [esp + 010h]
push eax
push 0
push 0Fh
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_74b86d
mov eax, dword ptr [esp + 010h]
cmp eax, 034000h
jb near ptr loc_74b8cb
cmp eax, 036003h
ja near ptr loc_74b8cb
push edi
call near ptr _RpGeometryStreamRead
mov ecx, dword ptr [esp + 02Ch]
add esp, 4
mov dword ptr [ecx + ebx*4], eax
mov edx, dword ptr [esp + 028h]
cmp dword ptr [edx + ebx*4], 0
je near ptr loc_74b8b9
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 058h]
inc edx
inc ebx
cmp ebx, eax
mov dword ptr [esp + 02Ch], edx
jl short loc_74b76e
loc_74b7d2:
lea eax, [esp + 028h]
test eax, eax
jne near ptr loc_74b901
loc_74b7de:
lea ecx, [esp + 030h]
push ecx
call near ptr __rwFrameListDeinitialize
push esi
push offset _clumpTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
push 0
push offset _DestroyClumpAtomic
push esi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
push 0
push offset _DestroyClumpLight
push esi
call near ptr _RpClumpForAllLights
push 0
push offset _DestroyClumpCamera
push esi
call near ptr _RpClumpForAllCameras
mov eax, dword ptr [esi + 4]
add esp, 030h
test eax, eax
je short loc_74b82d
push eax
call near ptr _RwFrameDestroyHierarchy
add esp, 4
loc_74b82d:
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c924ac]
push esi
mov ecx, dword ptr [edx + eax*1 + 4]
push ecx
call dword ptr [eax + 0148h]
push 08000001Ah
mov dword ptr [esp + 04Ch], ebp
call near ptr _Z8_rwerroriz
lea edx, [esp + 04Ch]
mov dword ptr [esp + 050h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 010h
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 044h
ret
loc_74b86d:
mov eax, dword ptr [esp + 02Ch]
xor edi, edi
test eax, eax
jle short loc_74b890
loc_74b877:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [eax + edi*4]
push ecx
call near ptr _RpGeometryDestroy
mov eax, dword ptr [esp + 030h]
add esp, 4
inc edi
cmp edi, eax
jl short loc_74b877
loc_74b890:
mov eax, dword ptr [esp + 028h]
test eax, eax
je near ptr loc_74b7de
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 0138h]
add esp, 4
mov dword ptr [esp + 028h], 0
jmp near ptr loc_74b7de
loc_74b8b9:
lea eax, [esp + 028h]
push eax
call near ptr _GeometryArrayDestroy
add esp, 4
jmp near ptr loc_74b7de
loc_74b8cb:
lea ecx, [esp + 028h]
push ecx
call near ptr _GeometryArrayDestroy
add esp, 4
jmp near ptr loc_74b7de
loc_74b8dd:
push 080000004h
mov dword ptr [esp + 044h], ebp
call near ptr _Z8_rwerroriz
lea edx, [esp + 044h]
mov dword ptr [esp + 048h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
jmp near ptr loc_74b7de
loc_74b901:
mov eax, dword ptr [esp + 048h]
xor ebx, ebx
test eax, eax
jle short loc_74b968
loc_74b90b:
lea eax, [esp + 014h]
push eax
push 0
push 014h
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_74ba15
lea ecx, [esp + 028h]
lea edx, [esp + 030h]
push ecx
push edx
push edi
call near ptr _ClumpAtomicStreamRead
add esp, 0Ch
xor ecx, ecx
test eax, eax
setne cl
test ecx, ecx
je near ptr loc_74ba15
mov ebp, dword ptr [esi + 8]
lea ecx, [esi + 8]
lea edx, [eax + 040h]
mov dword ptr [eax + 044h], ecx
inc ebx
mov dword ptr [edx], ebp
mov ebp, dword ptr [ecx]
mov dword ptr [ebp + 4], edx
mov dword ptr [ecx], edx
mov dword ptr [eax + 03Ch], esi
mov eax, dword ptr [esp + 048h]
cmp ebx, eax
jl short loc_74b90b
loc_74b968:
mov eax, dword ptr [esp + 04Ch]
xor ebp, ebp
test eax, eax
jle near ptr loc_74ba6d
loc_74b976:
push 0
push 0
push 1
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_74ba41
lea ecx, [esp + 058h]
push 4
push ecx
push edi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je near ptr loc_74ba41
push 0
push 0
push 012h
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_74ba41
push edi
call near ptr _RpLightStreamRead
mov ebx, eax
add esp, 4
xor eax, eax
test ebx, ebx
setne al
test eax, eax
je short loc_74ba41
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [edx + eax*4]
push ecx
push ebx
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
mov edx, dword ptr ds:[unk_c924dc]
lea eax, [esi + 010h]
add esp, 8
inc ebp
lea ecx, [ebx + edx*1]
mov ebx, dword ptr [eax]
lea edx, [ecx + 4]
mov dword ptr [ecx + 8], eax
mov dword ptr [edx], ebx
mov ebx, dword ptr [eax]
mov dword ptr [ebx + 4], edx
mov dword ptr [eax], edx
mov dword ptr [ecx], esi
mov eax, dword ptr [esp + 04Ch]
cmp ebp, eax
jl near ptr loc_74b976
jmp short loc_74ba6d
loc_74ba15:
mov eax, dword ptr [esp + 02Ch]
xor edi, edi
test eax, eax
jle near ptr loc_74bbd5
loc_74ba23:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [eax + edi*4]
push ecx
call near ptr _RpGeometryDestroy
mov eax, dword ptr [esp + 030h]
add esp, 4
inc edi
cmp edi, eax
jl short loc_74ba23
jmp near ptr loc_74bbd5
loc_74ba41:
mov eax, dword ptr [esp + 02Ch]
xor edi, edi
test eax, eax
jle near ptr loc_74bbd5
loc_74ba4f:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [eax + edi*4]
push ecx
call near ptr _RpGeometryDestroy
mov eax, dword ptr [esp + 030h]
add esp, 4
inc edi
cmp edi, eax
jl short loc_74ba4f
jmp near ptr loc_74bbd5
loc_74ba6d:
mov eax, dword ptr [esp + 050h]
xor ebp, ebp
test eax, eax
jle near ptr loc_74bb1c
loc_74ba7b:
push 0
push 0
push 1
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_74bbb2
lea ecx, [esp + 058h]
push 4
push ecx
push edi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je near ptr loc_74bbb2
push 0
push 0
push 5
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_74bbb2
push edi
call near ptr _RwCameraStreamRead
mov ebx, eax
add esp, 4
xor eax, eax
test ebx, ebx
setne al
test eax, eax
je near ptr loc_74bbb2
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [edx + eax*4]
push ecx
push ebx
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
mov edx, dword ptr ds:[unk_c924d8]
lea eax, [esi + 018h]
add esp, 8
inc ebp
lea ecx, [ebx + edx*1]
mov ebx, dword ptr [eax]
lea edx, [ecx + 4]
mov dword ptr [ecx + 8], eax
mov dword ptr [edx], ebx
mov ebx, dword ptr [eax]
mov dword ptr [ebx + 4], edx
mov dword ptr [eax], edx
mov dword ptr [ecx], esi
mov eax, dword ptr [esp + 050h]
cmp ebp, eax
jl near ptr loc_74ba7b
loc_74bb1c:
mov eax, dword ptr [esp + 02Ch]
xor ebx, ebx
test eax, eax
jle short loc_74bb3f
loc_74bb26:
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [ecx + ebx*4]
push edx
call near ptr _RpGeometryDestroy
mov eax, dword ptr [esp + 030h]
add esp, 4
inc ebx
cmp ebx, eax
jl short loc_74bb26
loc_74bb3f:
mov eax, dword ptr [esp + 028h]
test eax, eax
je short loc_74bb5e
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr [esp + 028h], 0
loc_74bb5e:
lea ecx, [esp + 030h]
push ecx
call near ptr __rwFrameListDeinitialize
push esi
push edi
push offset _clumpTKList
call near ptr __rwPluginRegistryReadDataChunks
add esp, 010h
test eax, eax
jne near ptr loc_74bc88
push esi
call near ptr _Z14RpClumpDestroyP7RpClump
push 08000001Ah
mov dword ptr [esp + 048h], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 048h]
mov dword ptr [esp + 04Ch], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 044h
ret
loc_74bbb2:
mov eax, dword ptr [esp + 02Ch]
xor edi, edi
test eax, eax
jle short loc_74bbd5
loc_74bbbc:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [eax + edi*4]
push ecx
call near ptr _RpGeometryDestroy
mov eax, dword ptr [esp + 030h]
add esp, 4
inc edi
cmp edi, eax
jl short loc_74bbbc
loc_74bbd5:
mov eax, dword ptr [esp + 028h]
test eax, eax
je short loc_74bbf5
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 0138h]
add esp, 4
mov dword ptr [esp + 028h], 0
loc_74bbf5:
lea eax, [esp + 030h]
push eax
call near ptr __rwFrameListDeinitialize
push esi
push offset _clumpTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
push 0
push offset _DestroyClumpAtomic
push esi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
push 0
push offset _DestroyClumpLight
push esi
call near ptr _RpClumpForAllLights
push 0
push offset _DestroyClumpCamera
push esi
call near ptr _RpClumpForAllCameras
mov eax, dword ptr [esi + 4]
add esp, 030h
test eax, eax
je short loc_74bc44
push eax
call near ptr _RwFrameDestroyHierarchy
add esp, 4
loc_74bc44:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c924ac]
push esi
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0148h]
push 08000001Ah
mov dword ptr [esp + 04Ch], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 050h], eax
lea eax, [esp + 04Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 010h
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 044h
ret
loc_74bc88:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 044h
ret
loc_74bc92:
push 080000004h
mov dword ptr [esp + 044h], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 048h], eax
lea eax, [esp + 044h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_74bcb5:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 044h
ret
db 090h
.text ends
end
