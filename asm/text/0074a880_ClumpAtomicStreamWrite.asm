.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryStreamGetSize:near
extern _RpGeometryStreamWrite:near
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern __rwFrameListFindFrame:near
extern __rwPluginRegistryGetSize:near
extern __rwPluginRegistryWriteDataChunks:near
extern __rwStreamWriteVersionedChunkHeader:near
extern _atomicTKList:byte
public _ClumpAtomicStreamWrite
public loc_74a8da
public loc_74a90f
public loc_74a934
public loc_74a96c
public loc_74a980
public loc_74a999
public loc_74a99d
public loc_74a9be
public loc_74a9e1
public loc_74a9f6
public loc_74aa03
.text segment byte public use32 'CODE'
_ClumpAtomicStreamWrite:
sub esp, 010h
push ebx
push ebp
mov ebx, dword ptr [esp + 01Ch]
push esi
mov esi, dword ptr [esp + 024h]
xor ebp, ebp
push edi
cmp dword ptr [esi + 010h], ebp
jne short loc_74a8da
mov eax, dword ptr [ebx + 018h]
push eax
call near ptr _RpGeometryStreamGetSize
mov edi, eax
push ebx
push offset _atomicTKList
add edi, 028h
call near ptr __rwPluginRegistryGetSize
mov ecx, dword ptr [esi]
lea eax, [edi + eax*1 + 0Ch]
push 0FFFFh
push 036003h
push eax
push 014h
push ecx
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 020h
test eax, eax
jne short loc_74a90f
mov dword ptr [esi + 014h], ebp
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_74a8da:
push ebx
push offset _atomicTKList
call near ptr __rwPluginRegistryGetSize
mov edx, dword ptr [esi]
add eax, 028h
push 0FFFFh
push 036003h
push eax
push 014h
push edx
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 01Ch
test eax, eax
jne short loc_74a90f
mov dword ptr [esi + 014h], ebp
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_74a90f:
mov eax, dword ptr [esi]
push 0FFFFh
push 036003h
push 010h
push 1
push eax
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_74a934
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_74a934:
mov eax, dword ptr [esi + 8]
xor ecx, ecx
mov cl, byte ptr [ebx + 2]
cmp eax, ebp
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], ebp
je short loc_74a96c
mov eax, dword ptr [ebx + 4]
lea edx, [esp + 010h]
push edx
lea ecx, [esi + 4]
push eax
push ecx
call near ptr __rwFrameListFindFrame
add esp, 0Ch
test eax, eax
jne short loc_74a96c
mov dword ptr [esi + 014h], ebp
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_74a96c:
cmp dword ptr [esi + 010h], ebp
je short loc_74a99d
mov ecx, dword ptr [esi + 010h]
mov edi, dword ptr [ebx + 018h]
xor eax, eax
cmp ecx, ebp
jle short loc_74a9f6
mov edx, dword ptr [esi + 0Ch]
loc_74a980:
cmp dword ptr [edx], edi
je short loc_74a999
inc eax
add edx, 4
cmp eax, ecx
jl short loc_74a980
mov dword ptr [esi + 014h], ebp
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 010h
ret
loc_74a999:
mov dword ptr [esp + 014h], eax
loc_74a99d:
mov eax, dword ptr [esi]
lea edx, [esp + 010h]
push 010h
push edx
push eax
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_74a9be
mov dword ptr [esi + 014h], ebp
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_74a9be:
cmp dword ptr [esi + 010h], ebp
jne short loc_74a9e1
mov ecx, dword ptr [esi]
mov edx, dword ptr [ebx + 018h]
push ecx
push edx
call near ptr _RpGeometryStreamWrite
add esp, 8
test eax, eax
jne short loc_74a9e1
mov dword ptr [esi + 014h], ebp
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_74a9e1:
mov eax, dword ptr [esi]
push ebx
push eax
push offset _atomicTKList
call near ptr __rwPluginRegistryWriteDataChunks
add esp, 0Ch
test eax, eax
jne short loc_74aa03
loc_74a9f6:
mov dword ptr [esi + 014h], ebp
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 010h
ret
loc_74aa03:
pop edi
pop esi
mov eax, ebx
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
