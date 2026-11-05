.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryAddMorphTargets:near
extern _RpGeometryCreate:near
extern _RpGeometryLock:near
extern _RpGeometryStreamRead__internal?:near
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern _RwStreamReadReal:near
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z27_rpMaterialListDeinitializeP14RpMaterialList:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _Z8_rwerroriz:near
extern __rpMaterialListStreamRead:near
extern __rpMaterialSetDefaultSurfaceProperties:near
extern __rwPluginRegistryReadDataChunks:near
extern _geometryTKList:byte
public _RpGeometryStreamRead
public loc_74d20e
public loc_74d225
public loc_74d262
public loc_74d29e
public loc_74d2b8
public loc_74d2dd
public loc_74d30f
public loc_74d333
public loc_74d344
public loc_74d3ac
public loc_74d3cc
public loc_74d40b
public loc_74d431
public loc_74d44d
public loc_74d463
public loc_74d474
public loc_74d48b
public loc_74d4d3
public loc_74d4fc
public loc_74d522
public loc_74d542
public loc_74d580
public loc_74d5a7
public loc_74d5b4
public loc_74d5be
public loc_74d5d0
public loc_74d5e7
public loc_74d5f6
public loc_74d600
public loc_74d61c
public loc_74d65b
public loc_74d679
public loc_74d67e
public loc_74d697
public loc_74d6ae
public loc_74d6ba
.text segment byte public use32 'CODE'
_RpGeometryStreamRead:
sub esp, 03Ch
lea eax, [esp + 040h]
push ebx
mov ebx, dword ptr [esp + 044h]
push ebp
push esi
push edi
push eax
push 0
push 1
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_74d6ba
mov eax, dword ptr [esp + 050h]
cmp eax, 034000h
jb near ptr loc_74d697
cmp eax, 036003h
ja near ptr loc_74d697
cmp eax, 034001h
push 010h
jae short loc_74d20e
lea ecx, [esp + 028h]
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 010h
jne near ptr loc_74d6ba
lea edx, [esp + 018h]
push 0Ch
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 0Ch
je short loc_74d225
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret
loc_74d20e:
lea eax, [esp + 028h]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 010h
jne near ptr loc_74d6ba
loc_74d225:
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 02Ch]
push ecx
push edx
push eax
call near ptr _RpGeometryCreate
mov esi, eax
add esp, 0Ch
test esi, esi
je near ptr loc_74d6ba
mov eax, dword ptr [esp + 030h]
cmp eax, 1
jle short loc_74d262
dec eax
push eax
push esi
call near ptr _RpGeometryAddMorphTargets
add esp, 8
test eax, eax
jl near ptr loc_74d522
loc_74d262:
test dword ptr [esi + 8], 01000000h
jne near ptr loc_74d333
mov eax, dword ptr [esi + 014h]
test eax, eax
je near ptr loc_74d333
test byte ptr [esp + 024h], 8
je short loc_74d29e
lea edi, [eax*4]
mov eax, dword ptr [esi + 030h]
push edi
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, edi
jne near ptr loc_74d522
loc_74d29e:
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
jle short loc_74d2dd
mov eax, dword ptr [esi + 014h]
xor edi, edi
shl eax, 3
test ecx, ecx
mov dword ptr [esp + 010h], eax
jle short loc_74d2dd
lea ebp, [esi + 034h]
loc_74d2b8:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [ebp]
push eax
push ecx
push ebx
call near ptr _RwStreamReadReal
add esp, 0Ch
test eax, eax
je near ptr loc_74d3ac
mov eax, dword ptr [esi + 01Ch]
inc edi
add ebp, 4
cmp edi, eax
jl short loc_74d2b8
loc_74d2dd:
mov eax, dword ptr [esi + 010h]
test eax, eax
mov dword ptr [esp + 010h], eax
je short loc_74d333
mov edi, dword ptr [esi + 02Ch]
mov ecx, eax
lea ebp, [ecx*8]
push ebp
push edi
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, ebp
jne near ptr loc_74d3ac
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je short loc_74d333
loc_74d30f:
mov ax, word ptr [edi]
mov dx, word ptr [edi + 2]
mov word ptr [edi], dx
mov dx, word ptr [edi + 6]
mov word ptr [edi + 2], ax
mov ax, word ptr [edi + 4]
mov word ptr [edi + 4], dx
mov word ptr [edi + 6], ax
add edi, 8
dec ecx
jne short loc_74d30f
loc_74d333:
mov eax, dword ptr [esi + 018h]
xor ebp, ebp
cmp eax, ebp
mov dword ptr [esp + 010h], ebp
jle near ptr loc_74d48b
loc_74d344:
mov edi, dword ptr [esi + 05Ch]
lea eax, [esp + 034h]
push 018h
push eax
push ebx
add edi, ebp
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 018h
jne near ptr loc_74d522
mov edx, dword ptr [esp + 034h]
lea ecx, [edi + 4]
mov dword ptr [edi + 4], edx
mov eax, dword ptr [esp + 038h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [esp + 040h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 044h]
test eax, eax
je near ptr loc_74d44d
mov eax, dword ptr [esp + 048h]
test eax, eax
mov eax, dword ptr [esi + 014h]
je near ptr loc_74d431
mov edx, dword ptr [edi + 014h]
lea ecx, [eax + eax*2]
shl ecx, 3
push ecx
push edx
jmp near ptr loc_74d463
loc_74d3ac:
mov ax, word ptr [esi + 0Eh]
movsx edx, ax
dec edx
test edx, edx
jg near ptr loc_74d5e7
mov eax, dword ptr [esi + 058h]
test eax, eax
je short loc_74d3cc
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_74d3cc:
mov ax, word ptr [esi + 0Eh]
push 0FFFh
push esi
mov word ptr [esi + 0Eh], ax
call near ptr _RpGeometryLock
push esi
push offset _geometryTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 05Ch]
add esp, 010h
test eax, eax
je short loc_74d40b
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov dword ptr [esi + 05Ch], 0
loc_74d40b:
lea edx, [esi + 020h]
push edx
call near ptr _Z27_rpMaterialListDeinitializeP14RpMaterialList
dec word ptr [esi + 0Eh]
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0138h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret
loc_74d431:
mov ecx, dword ptr [edi + 014h]
lea eax, [eax + eax*2]
shl eax, 2
push eax
push ecx
push ebx
call near ptr _RwStreamReadReal
add esp, 0Ch
test eax, eax
je near ptr loc_74d522
loc_74d44d:
mov eax, dword ptr [esp + 048h]
test eax, eax
je short loc_74d474
mov eax, dword ptr [esi + 014h]
lea edx, [eax + eax*2]
mov eax, dword ptr [edi + 018h]
shl edx, 2
push edx
push eax
loc_74d463:
push ebx
call near ptr _RwStreamReadReal
add esp, 0Ch
test eax, eax
je near ptr loc_74d522
loc_74d474:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 018h]
inc eax
add ebp, 01Ch
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_74d344
loc_74d48b:
lea eax, [esp + 050h]
push eax
push 0
push 8
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_74d6ba
mov eax, dword ptr [esp + 050h]
cmp eax, 034000h
jb near ptr loc_74d600
cmp eax, 036003h
ja near ptr loc_74d600
cmp eax, 034001h
jae short loc_74d4d3
lea ecx, [esp + 018h]
push ecx
call near ptr __rpMaterialSetDefaultSurfaceProperties
add esp, 4
loc_74d4d3:
lea edx, [esi + 020h]
push edx
push ebx
call near ptr __rpMaterialListStreamRead
add esp, 8
test eax, eax
je near ptr loc_74d5b4
cmp dword ptr [esp + 050h], 034001h
jae short loc_74d4fc
push 0
call near ptr __rpMaterialSetDefaultSurfaceProperties
add esp, 4
loc_74d4fc:
push esi
push ebx
push offset _geometryTKList
call near ptr __rwPluginRegistryReadDataChunks
add esp, 0Ch
test eax, eax
jne near ptr loc_74d5a7
mov ax, word ptr [esi + 0Eh]
movsx edx, ax
dec edx
test edx, edx
jmp near ptr loc_74d5be
loc_74d522:
mov ax, word ptr [esi + 0Eh]
movsx ecx, ax
dec ecx
test ecx, ecx
jg near ptr loc_74d5e7
mov eax, dword ptr [esi + 058h]
test eax, eax
je short loc_74d542
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_74d542:
mov dx, word ptr [esi + 0Eh]
push 0FFFh
push esi
mov word ptr [esi + 0Eh], dx
call near ptr _RpGeometryLock
push esi
push offset _geometryTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 05Ch]
add esp, 010h
test eax, eax
je short loc_74d580
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr [esi + 05Ch], 0
loc_74d580:
lea ecx, [esi + 020h]
push ecx
call near ptr _Z27_rpMaterialListDeinitializeP14RpMaterialList
dec word ptr [esi + 0Eh]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0138h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret
loc_74d5a7:
push esi
call near ptr _Z16RpGeometryUnlockP10RpGeometry
add esp, 4
test eax, eax
jne short loc_74d5f6
loc_74d5b4:
mov ax, word ptr [esi + 0Eh]
movsx ecx, ax
dec ecx
test ecx, ecx
loc_74d5be:
jg short loc_74d5e7
mov eax, dword ptr [esi + 058h]
test eax, eax
je short loc_74d5d0
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_74d5d0:
dec word ptr [esi + 0Eh]
push esi
call near ptr _RpGeometryStreamRead__internal?
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret
loc_74d5e7:
dec eax
pop edi
mov word ptr [esi + 0Eh], ax
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret
loc_74d5f6:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret
loc_74d600:
mov ax, word ptr [esi + 0Eh]
movsx edx, ax
dec edx
test edx, edx
jg short loc_74d679
mov eax, dword ptr [esi + 058h]
test eax, eax
je short loc_74d61c
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_74d61c:
mov ax, word ptr [esi + 0Eh]
push 0FFFh
push esi
mov word ptr [esi + 0Eh], ax
call near ptr _RpGeometryLock
push esi
push offset _geometryTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 05Ch]
add esp, 010h
test eax, eax
je short loc_74d65b
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov dword ptr [esi + 05Ch], 0
loc_74d65b:
lea edx, [esi + 020h]
push edx
call near ptr _Z27_rpMaterialListDeinitializeP14RpMaterialList
dec word ptr [esi + 0Eh]
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0138h]
add esp, 8
jmp short loc_74d67e
loc_74d679:
dec eax
mov word ptr [esi + 0Eh], ax
loc_74d67e:
push 080000004h
mov dword ptr [esp + 014h], 2
call near ptr _Z8_rwerroriz
lea ecx, [esp + 014h]
push ecx
jmp short loc_74d6ae
loc_74d697:
push 080000004h
mov dword ptr [esp + 014h], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 014h]
push edx
loc_74d6ae:
mov dword ptr [esp + 01Ch], eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_74d6ba:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
