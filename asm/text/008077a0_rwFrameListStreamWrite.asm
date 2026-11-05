.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern __rwPluginRegistryGetSize:near
extern __rwPluginRegistryWriteDataChunks:near
extern __rwStreamWriteVersionedChunkHeader:near
extern _frameTKList:byte
public __rwFrameListStreamWrite
public loc_8077c4
public loc_8077e3
public loc_807809
public loc_80783e
public loc_807859
public loc_807863
public loc_807874
public loc_8078e7
public loc_8078f3
public loc_8078fb
public loc_807932
public loc_80793b
public loc_80795f
public loc_807969
.text segment byte public use32 'CODE'
__rwFrameListStreamWrite:
sub esp, 03Ch
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 04Ch]
push edi
xor edi, edi
mov eax, dword ptr [esi + 4]
lea ecx, [eax*8]
sub ecx, eax
test eax, eax
lea ebx, [ecx*8 + 010h]
jle short loc_8077e3
loc_8077c4:
mov edx, dword ptr [esi]
mov eax, dword ptr [edx + edi*4]
push eax
push offset _frameTKList
call near ptr __rwPluginRegistryGetSize
add esp, 8
lea ebx, [ebx + eax*1 + 0Ch]
mov eax, dword ptr [esi + 4]
inc edi
cmp edi, eax
jl short loc_8077c4
loc_8077e3:
mov ebp, dword ptr [esp + 054h]
push 0FFFFh
push 036003h
push ebx
push 0Eh
push ebp
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_807809
pop edi
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret
loc_807809:
mov eax, dword ptr [esi + 4]
push 0FFFFh
push 036003h
lea ecx, [eax*8]
sub ecx, eax
lea eax, [ecx*8 + 4]
push eax
push 1
push ebp
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_80783e
pop edi
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret
loc_80783e:
mov edx, dword ptr [esi + 4]
lea eax, [esp + 010h]
push 4
push eax
push ebp
mov dword ptr [esp + 01Ch], edx
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_807863
loc_807859:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret
loc_807863:
mov ebx, dword ptr [esi + 4]
xor eax, eax
test ebx, ebx
mov dword ptr [esp + 050h], eax
jle near ptr loc_807932
loc_807874:
mov edi, dword ptr [esi]
mov ecx, dword ptr [edi + eax*4]
lea eax, [ecx + 010h]
mov edx, eax
mov ebp, dword ptr [edx]
mov dword ptr [esp + 014h], ebp
mov ebp, dword ptr [edx + 4]
mov dword ptr [esp + 018h], ebp
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 01Ch], edx
lea edx, [eax + 010h]
mov ebp, dword ptr [eax + 010h]
mov dword ptr [esp + 020h], ebp
mov ebp, dword ptr [edx + 4]
mov dword ptr [esp + 024h], ebp
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 028h], edx
lea edx, [eax + 020h]
mov ebp, dword ptr [eax + 020h]
mov dword ptr [esp + 02Ch], ebp
mov ebp, dword ptr [edx + 4]
mov dword ptr [esp + 030h], ebp
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 034h], edx
lea edx, [eax + 030h]
mov ebp, dword ptr [eax + 030h]
mov dword ptr [esp + 038h], ebp
mov ebp, dword ptr [edx + 4]
mov dword ptr [esp + 03Ch], ebp
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 040h], edx
mov ecx, dword ptr [ecx + 4]
test ecx, ecx
je short loc_8078f3
xor edx, edx
test ebx, ebx
jle short loc_8078f3
loc_8078e7:
cmp dword ptr [edi], ecx
je short loc_807969
inc edx
add edi, 4
cmp edx, ebx
jl short loc_8078e7
loc_8078f3:
mov dword ptr [esp + 044h], 0FFFFFFFFh
loc_8078fb:
mov ebp, dword ptr [esp + 054h]
mov eax, dword ptr [eax + 0Ch]
lea ecx, [esp + 014h]
push 038h
push ecx
push ebp
mov dword ptr [esp + 054h], eax
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
je near ptr loc_807859
mov eax, dword ptr [esp + 050h]
mov ebx, dword ptr [esi + 4]
inc eax
cmp eax, ebx
mov dword ptr [esp + 050h], eax
jl near ptr loc_807874
loc_807932:
mov eax, dword ptr [esi + 4]
xor edi, edi
test eax, eax
jle short loc_80795f
loc_80793b:
mov edx, dword ptr [esi]
mov eax, dword ptr [edx + edi*4]
push eax
push ebp
push offset _frameTKList
call near ptr __rwPluginRegistryWriteDataChunks
add esp, 0Ch
test eax, eax
je near ptr loc_807859
mov eax, dword ptr [esi + 4]
inc edi
cmp edi, eax
jl short loc_80793b
loc_80795f:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret
loc_807969:
mov dword ptr [esp + 044h], edx
jmp short loc_8078fb
db 090h
.text ends
end
