.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwTextureStreamGetSize:near
extern _RwTextureStreamWrite:near
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern __rwPluginRegistryGetSize:near
extern __rwPluginRegistryWriteDataChunks:near
extern __rwStreamWriteVersionedChunkHeader:near
extern _materialTKList:byte
public _RpMaterialStreamWrite
public loc_74e072
public loc_74e0a5
public loc_74e0c6
public loc_74e113
public loc_74e12d
.text segment byte public use32 'CODE'
_RpMaterialStreamWrite:
sub esp, 01Ch
push esi
mov esi, dword ptr [esp + 024h]
push edi
mov edi, 028h
mov eax, dword ptr [esi]
test eax, eax
je short loc_74e072
push eax
call near ptr _RwTextureStreamGetSize
mov edi, eax
add esp, 4
add edi, 034h
loc_74e072:
push esi
push offset _materialTKList
call near ptr __rwPluginRegistryGetSize
lea eax, [edi + eax*1 + 0Ch]
mov edi, dword ptr [esp + 034h]
push 0FFFFh
push 036003h
push eax
push 7
push edi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 01Ch
test eax, eax
jne short loc_74e0a5
pop edi
pop esi
add esp, 01Ch
ret
loc_74e0a5:
push 0FFFFh
push 036003h
push 01Ch
push 1
push edi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_74e0c6
pop edi
pop esi
add esp, 01Ch
ret
loc_74e0c6:
mov ecx, dword ptr [esi]
xor eax, eax
test ecx, ecx
lea ecx, [esi + 0Ch]
push 01Ch
setne al
mov edx, dword ptr [ecx]
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esi + 4]
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 020h], eax
lea eax, [esp + 0Ch]
mov ecx, dword ptr [ecx + 8]
push eax
push edi
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 018h], edx
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_74e113
pop edi
pop esi
add esp, 01Ch
ret
loc_74e113:
mov eax, dword ptr [esi]
test eax, eax
je short loc_74e12d
push edi
push eax
call near ptr _RwTextureStreamWrite
add esp, 8
test eax, eax
jne short loc_74e12d
pop edi
pop esi
add esp, 01Ch
ret
loc_74e12d:
push esi
push edi
push offset _materialTKList
call near ptr __rwPluginRegistryWriteDataChunks
add esp, 0Ch
neg eax
sbb eax, eax
pop edi
and eax, esi
pop esi
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
