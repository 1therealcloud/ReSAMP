.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ClumpAtomicAddSize:near
extern _ClumpAtomicStreamWrite:near
extern _ClumpCameraAddSize:near
extern _ClumpCameraStreamWrite:near
extern _ClumpLightAddSize:near
extern _ClumpLightStreamWrite:near
extern _CountLight:near
extern _GeometryArrayDestroy:near
extern _GeometryListInitialize:near
extern _RpClumpForAllCameras:near
extern _RpClumpForAllLights:near
extern _RpGeometryDestroy:near
extern _RpGeometryStreamGetSize:near
extern _RpGeometryStreamWrite:near
extern _RwEngineInstance:byte
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z22_rwFrameListInitializeP11rwFrameListP7RwFrame:near
extern __rwFrameListDeinitialize:near
extern __rwFrameListStreamGetSize:near
extern __rwFrameListStreamWrite:near
extern __rwPluginRegistryGetSize:near
extern __rwPluginRegistryWriteDataChunks:near
extern __rwStreamWriteVersionedChunkHeader:near
extern _clumpTKList:byte
extern unk_c924d8:byte
extern unk_c924dc:byte
public _Z18RpClumpStreamWriteP7RpClumpP8RwStream
public loc_74aa85
public loc_74aaa2
public loc_74ab02
public loc_74ab28
public loc_74ab4b
public loc_74ab57
public loc_74ab65
public loc_74ab9e
public loc_74abae
public loc_74abb2
public loc_74abd2
public loc_74abef
public loc_74ac18
public loc_74ac3a
public loc_74ac49
public loc_74ac66
public loc_74acd1
public loc_74acf3
public loc_74ad05
public loc_74ad22
public loc_74ad3c
public loc_74ad63
public loc_74ad67
public loc_74ad81
public loc_74ada8
public loc_74add1
public loc_74addb
public loc_74adf4
public loc_74ae0c
public loc_74ae16
.text segment byte public use32 'CODE'
_Z18RpClumpStreamWriteP7RpClumpP8RwStream:
sub esp, 038h
push ebx
push ebp
mov ebp, dword ptr [esp + 044h]
push esi
push edi
lea ecx, [esp + 01Ch]
mov eax, dword ptr [ebp + 4]
mov dword ptr [esp + 010h], 018h
push eax
push ecx
call near ptr _Z22_rwFrameListInitializeP11rwFrameListP7RwFrame
add esp, 8
test eax, eax
je near ptr loc_74ab02
lea edx, [esp + 01Ch]
push edx
call near ptr __rwFrameListStreamGetSize
mov ecx, dword ptr [esp + 014h]
lea edx, [ecx + eax*1 + 0Ch]
lea eax, [esp + 020h]
push eax
mov dword ptr [esp + 018h], edx
call near ptr __rwFrameListDeinitialize
lea ecx, [esp + 01Ch]
xor edi, edi
push ebp
push ecx
mov dword ptr [esp + 028h], edi
call near ptr _GeometryListInitialize
add esp, 010h
test eax, eax
je near ptr loc_74ab02
mov eax, dword ptr [esp + 018h]
mov esi, 010h
cmp eax, edi
jle short loc_74aaa2
loc_74aa85:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [edx + edi*4]
push eax
call near ptr _RpGeometryStreamGetSize
add esp, 4
lea esi, [esi + eax*1 + 0Ch]
mov eax, dword ptr [esp + 018h]
inc edi
cmp edi, eax
jl short loc_74aa85
loc_74aaa2:
mov eax, dword ptr [esp + 010h]
lea edx, [esp + 014h]
push edx
lea ecx, [eax + esi*1 + 0Ch]
mov dword ptr [esp + 014h], ecx
call near ptr _GeometryArrayDestroy
lea eax, [esp + 014h]
push eax
push offset _ClumpAtomicAddSize
push ebp
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
lea ecx, [esp + 020h]
push ecx
push offset _ClumpLightAddSize
push ebp
call near ptr _RpClumpForAllLights
lea edx, [esp + 02Ch]
push edx
push offset _ClumpCameraAddSize
push ebp
call near ptr _RpClumpForAllCameras
push ebp
push offset _clumpTKList
call near ptr __rwPluginRegistryGetSize
mov ecx, dword ptr [esp + 040h]
add esp, 030h
lea eax, [ecx + eax*1 + 0Ch]
mov dword ptr [esp + 010h], eax
loc_74ab02:
mov edi, dword ptr [esp + 050h]
push 0FFFFh
push 036003h
push eax
push 010h
push edi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_74ab28
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_74ab28:
push 0FFFFh
push 036003h
push 0Ch
push 1
push edi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_74ab4b
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_74ab4b:
mov eax, dword ptr [ebp + 8]
lea ebx, [ebp + 8]
xor ecx, ecx
cmp eax, ebx
je short loc_74ab65
loc_74ab57:
lea edx, [eax - 040h]
inc ecx
test edx, edx
je short loc_74ab65
mov eax, dword ptr [eax]
cmp eax, ebx
jne short loc_74ab57
loc_74ab65:
lea eax, [esp + 04Ch]
mov dword ptr [esp + 024h], ecx
push eax
push offset _CountLight
push ebp
mov dword ptr [esp + 058h], 0
call near ptr _RpClumpForAllLights
mov ecx, dword ptr [esp + 058h]
mov eax, dword ptr [ebp + 018h]
lea esi, [ebp + 018h]
mov dword ptr [esp + 034h], ecx
add esp, 0Ch
xor ecx, ecx
cmp eax, esi
je short loc_74abb2
mov edx, dword ptr ds:[unk_c924d8]
loc_74ab9e:
mov edi, eax
inc ecx
sub edi, edx
sub edi, 4
je short loc_74abae
mov eax, dword ptr [eax]
cmp eax, esi
jne short loc_74ab9e
loc_74abae:
mov edi, dword ptr [esp + 050h]
loc_74abb2:
lea edx, [esp + 024h]
push 0Ch
push edx
push edi
mov dword ptr [esp + 038h], ecx
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_74abd2
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_74abd2:
mov eax, dword ptr [ebp + 4]
lea ecx, [esp + 034h]
push eax
push ecx
call near ptr _Z22_rwFrameListInitializeP11rwFrameListP7RwFrame
add esp, 8
test eax, eax
jne short loc_74abef
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_74abef:
lea edx, [esp + 034h]
push edi
push edx
call near ptr __rwFrameListStreamWrite
add esp, 8
test eax, eax
jne short loc_74ac18
lea eax, [esp + 034h]
push eax
call near ptr __rwFrameListDeinitialize
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_74ac18:
lea ecx, [esp + 03Ch]
push ebp
push ecx
mov dword ptr [esp + 048h], 0
call near ptr _GeometryListInitialize
add esp, 8
test eax, eax
jne short loc_74ac3a
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_74ac3a:
mov eax, dword ptr [esp + 040h]
xor esi, esi
test eax, eax
mov edi, 010h
jle short loc_74ac66
loc_74ac49:
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [edx + esi*4]
push eax
call near ptr _RpGeometryStreamGetSize
add esp, 4
lea edi, [edi + eax*1 + 0Ch]
mov eax, dword ptr [esp + 040h]
inc esi
cmp esi, eax
jl short loc_74ac49
loc_74ac66:
push 0FFFFh
push 036003h
push edi
mov edi, dword ptr [esp + 05Ch]
push 01Ah
push edi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
je near ptr loc_74add1
push 0FFFFh
push 036003h
push 4
push 1
push edi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
je near ptr loc_74add1
mov eax, dword ptr [esp + 040h]
lea ecx, [esp + 04Ch]
push 4
push ecx
push edi
mov dword ptr [esp + 058h], eax
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
je near ptr loc_74add1
mov eax, dword ptr [esp + 040h]
xor esi, esi
test eax, eax
jle short loc_74acf3
loc_74acd1:
mov edx, dword ptr [esp + 03Ch]
push edi
mov eax, dword ptr [edx + esi*4]
push eax
call near ptr _RpGeometryStreamWrite
add esp, 8
test eax, eax
je near ptr loc_74add1
mov eax, dword ptr [esp + 040h]
inc esi
cmp esi, eax
jl short loc_74acd1
loc_74acf3:
mov eax, dword ptr [ebx]
mov dword ptr [esp + 044h], 1
cmp eax, ebx
mov dword ptr [esp + 030h], edi
je short loc_74ad22
loc_74ad05:
mov esi, dword ptr [eax]
lea ecx, [esp + 030h]
add eax, -040h
push ecx
push eax
call near ptr _ClumpAtomicStreamWrite
add esp, 8
test eax, eax
je short loc_74ad22
cmp esi, ebx
mov eax, esi
jne short loc_74ad05
loc_74ad22:
mov eax, dword ptr [esp + 028h]
test eax, eax
jle short loc_74ad67
mov eax, dword ptr [esp + 044h]
test eax, eax
je short loc_74ad67
mov ecx, dword ptr [ebp + 010h]
lea edi, [ebp + 010h]
cmp ecx, edi
je short loc_74ad63
loc_74ad3c:
mov esi, dword ptr ds:[unk_c924dc]
mov eax, ecx
sub eax, esi
mov esi, dword ptr [ecx]
lea edx, [esp + 030h]
sub eax, 4
push edx
push eax
call near ptr _ClumpLightStreamWrite
add esp, 8
test eax, eax
je short loc_74ad63
cmp esi, edi
mov ecx, esi
jne short loc_74ad3c
loc_74ad63:
mov edi, dword ptr [esp + 050h]
loc_74ad67:
mov eax, dword ptr [esp + 02Ch]
test eax, eax
jle short loc_74ada8
mov eax, dword ptr [esp + 044h]
test eax, eax
je short loc_74ada8
mov ecx, dword ptr [ebp + 018h]
lea ebx, [ebp + 018h]
cmp ecx, ebx
je short loc_74ada8
loc_74ad81:
mov edx, dword ptr ds:[unk_c924d8]
mov esi, dword ptr [ecx]
mov eax, ecx
lea ecx, [esp + 030h]
sub eax, edx
push ecx
sub eax, 4
push eax
call near ptr _ClumpCameraStreamWrite
add esp, 8
test eax, eax
je short loc_74ada8
cmp esi, ebx
mov ecx, esi
jne short loc_74ad81
loc_74ada8:
lea edx, [esp + 03Ch]
push edx
call near ptr _GeometryArrayDestroy
lea eax, [esp + 038h]
push eax
call near ptr __rwFrameListDeinitialize
mov eax, dword ptr [esp + 04Ch]
add esp, 8
test eax, eax
jne short loc_74ae16
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 038h
ret
loc_74add1:
mov eax, dword ptr [esp + 040h]
xor esi, esi
test eax, eax
jle short loc_74adf4
loc_74addb:
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [eax + esi*4]
push ecx
call near ptr _RpGeometryDestroy
mov eax, dword ptr [esp + 044h]
add esp, 4
inc esi
cmp esi, eax
jl short loc_74addb
loc_74adf4:
mov eax, dword ptr [esp + 03Ch]
test eax, eax
je short loc_74ae0c
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 0138h]
add esp, 4
loc_74ae0c:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 038h
ret
loc_74ae16:
push ebp
push edi
push offset _clumpTKList
call near ptr __rwPluginRegistryWriteDataChunks
add esp, 0Ch
neg eax
sbb eax, eax
pop edi
and eax, ebp
pop esi
pop ebp
pop ebx
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
