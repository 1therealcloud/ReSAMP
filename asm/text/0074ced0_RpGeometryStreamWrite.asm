.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _GeometryStreamGetSizeActual:near
extern _RwStreamWriteReal:near
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern __rpMaterialListStreamGetSize:near
extern __rpMaterialListStreamWrite:near
extern __rwPluginRegistryGetSize:near
extern __rwPluginRegistryWriteDataChunks:near
extern __rwStreamWriteVersionedChunkHeader:near
extern _geometryTKList:byte
public _RpGeometryStreamWrite
public loc_74cf20
public loc_74cf2a
public loc_74cf55
public loc_74cf9a
public loc_74cfd8
public loc_74cff4
public loc_74cff8
public loc_74d018
public loc_74d022
public loc_74d06b
public loc_74d07a
public loc_74d0b6
public loc_74d0d2
public loc_74d115
public loc_74d140
public loc_74d14f
public loc_74d168
.text segment byte public use32 'CODE'
_RpGeometryStreamWrite:
sub esp, 030h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 040h]
push edi
push esi
call near ptr _GeometryStreamGetSizeActual
mov edi, eax
lea eax, [esi + 020h]
push eax
add edi, 0Ch
call near ptr __rpMaterialListStreamGetSize
push esi
push offset _geometryTKList
lea edi, [edi + eax*1 + 0Ch]
call near ptr __rwPluginRegistryGetSize
mov ebp, dword ptr [esp + 058h]
lea eax, [edi + eax*1 + 0Ch]
push 0FFFFh
push 036003h
push eax
push 0Fh
push ebp
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 024h
test eax, eax
jne short loc_74cf2a
loc_74cf20:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 030h
ret
loc_74cf2a:
push 0FFFFh
push 036003h
push esi
call near ptr _GeometryStreamGetSizeActual
add esp, 4
push eax
push 1
push ebp
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_74cf55
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
loc_74cf55:
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [esi + 8]
and eax, 0FFh
mov edx, dword ptr [esi + 014h]
shl eax, 010h
or eax, ecx
mov ecx, dword ptr [esi + 010h]
mov dword ptr [esp + 01Ch], ecx
lea ecx, [esp + 018h]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esi + 018h]
push 010h
push ecx
push ebp
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 030h], eax
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_74cf9a
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
loc_74cf9a:
mov eax, dword ptr [esi + 8]
test eax, 01000000h
jne near ptr loc_74d06b
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je near ptr loc_74d06b
test al, 8
je short loc_74cfd8
mov eax, dword ptr [esi + 030h]
lea edx, [ecx*4]
push edx
push eax
push ebp
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_74cfd8
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
loc_74cfd8:
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
jle short loc_74d018
mov eax, dword ptr [esi + 014h]
xor edi, edi
shl eax, 3
test ecx, ecx
mov dword ptr [esp + 044h], eax
jle short loc_74d018
lea ebx, [esi + 034h]
jmp short loc_74cff8
loc_74cff4:
mov eax, dword ptr [esp + 044h]
loc_74cff8:
mov ecx, dword ptr [ebx]
push eax
push ecx
push ebp
call near ptr _RwStreamWriteReal
add esp, 0Ch
test eax, eax
je near ptr loc_74cf20
mov eax, dword ptr [esi + 01Ch]
inc edi
add ebx, 4
cmp edi, eax
jl short loc_74cff4
loc_74d018:
mov ebx, dword ptr [esi + 010h]
test ebx, ebx
je short loc_74d06b
mov edi, dword ptr [esi + 02Ch]
loc_74d022:
xor edx, edx
xor eax, eax
mov dx, word ptr [edi]
mov ax, word ptr [edi + 2]
shl edx, 010h
or edx, eax
xor ecx, ecx
mov dword ptr [esp + 010h], edx
mov cx, word ptr [edi + 4]
xor edx, edx
lea eax, [esp + 010h]
mov dx, word ptr [edi + 6]
push 8
shl ecx, 010h
or ecx, edx
push eax
push ebp
dec ebx
mov dword ptr [esp + 020h], ecx
add edi, 8
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
je near ptr loc_74cf20
test ebx, ebx
jne short loc_74d022
loc_74d06b:
mov eax, dword ptr [esi + 018h]
xor ebx, ebx
test eax, eax
jle near ptr loc_74d14f
xor edi, edi
loc_74d07a:
mov ecx, dword ptr [esi + 05Ch]
lea eax, [edi + ecx*1]
lea edx, [eax + 4]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 02Ch], ecx
mov ecx, dword ptr [edx + 8]
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [edx + 0Ch]
test ecx, 01000000h
mov dword ptr [esp + 034h], edx
je short loc_74d0b6
xor eax, eax
mov dword ptr [esp + 038h], eax
mov dword ptr [esp + 03Ch], eax
jmp short loc_74d0d2
loc_74d0b6:
mov edx, dword ptr [eax + 014h]
xor ecx, ecx
test edx, edx
setne cl
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [eax + 018h]
xor edx, edx
test ecx, ecx
setne dl
mov dword ptr [esp + 03Ch], edx
loc_74d0d2:
lea eax, [esp + 028h]
push 018h
push eax
push ebp
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
je near ptr loc_74cf20
mov eax, dword ptr [esp + 038h]
test eax, eax
je short loc_74d115
mov eax, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 05Ch]
lea ecx, [eax + eax*2]
mov eax, dword ptr [edi + edx*1 + 014h]
shl ecx, 2
push ecx
push eax
push ebp
call near ptr _RwStreamWriteReal
add esp, 0Ch
test eax, eax
je near ptr loc_74cf20
loc_74d115:
mov eax, dword ptr [esp + 03Ch]
test eax, eax
je short loc_74d140
mov eax, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 05Ch]
lea ecx, [eax + eax*2]
mov eax, dword ptr [edi + edx*1 + 018h]
shl ecx, 2
push ecx
push eax
push ebp
call near ptr _RwStreamWriteReal
add esp, 0Ch
test eax, eax
je near ptr loc_74cf20
loc_74d140:
mov eax, dword ptr [esi + 018h]
inc ebx
add edi, 01Ch
cmp ebx, eax
jl near ptr loc_74d07a
loc_74d14f:
lea eax, [esi + 020h]
push ebp
push eax
call near ptr __rpMaterialListStreamWrite
add esp, 8
test eax, eax
jne short loc_74d168
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
loc_74d168:
push esi
push ebp
push offset _geometryTKList
call near ptr __rwPluginRegistryWriteDataChunks
add esp, 0Ch
neg eax
sbb eax, eax
pop edi
and eax, esi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
