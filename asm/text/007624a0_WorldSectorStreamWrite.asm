.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt16:near
extern _RwStreamWriteReal:near
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern __rwPluginRegistryGetSize:near
extern __rwPluginRegistryWriteDataChunks:near
extern __rwStreamWriteVersionedChunkHeader:near
extern _sectorTKList:byte
public _WorldSectorStreamWrite
public loc_7624dd
public loc_7624e5
public loc_7624f9
public loc_762526
public loc_762530
public loc_762560
public loc_762568
public loc_76257c
public loc_76259e
public loc_762617
public loc_762655
public loc_762682
public loc_7626af
public loc_7626cb
public loc_7626f5
public loc_762723
.text segment byte public use32 'CODE'
_WorldSectorStreamWrite:
sub esp, 02Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 040h]
push esi
mov esi, dword ptr [esp + 03Ch]
push edi
mov eax, dword ptr [ebp + 8]
mov edi, 02Ch
test eax, 01000000h
jne short loc_7624f9
mov dl, byte ptr [esp + 04Ch]
xor eax, eax
mov ax, word ptr [esi + 082h]
test dl, 010h
lea ecx, [eax + eax*2]
lea ecx, [ecx*4 + 02Ch]
je short loc_7624dd
lea ecx, [ecx + eax*4]
loc_7624dd:
test dl, 8
je short loc_7624e5
lea ecx, [ecx + eax*4]
loc_7624e5:
mov edx, dword ptr [ebp + 020h]
imul edx, eax
xor eax, eax
mov ax, word ptr [esi + 084h]
add edx, eax
lea edi, [ecx + edx*8]
loc_7624f9:
push esi
push offset _sectorTKList
call near ptr __rwPluginRegistryGetSize
mov ebx, dword ptr [esp + 04Ch]
lea edi, [eax + edi*1 + 018h]
push 0FFFFh
push 036003h
push edi
push 9
push ebx
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 01Ch
test eax, eax
jne short loc_762530
loc_762526:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 02Ch
ret
loc_762530:
mov eax, dword ptr [ebp + 8]
mov edi, 01000000h
db 085h,0C7h ; test edi, eax
mov ecx, 02Ch
jne short loc_76257c
mov dl, byte ptr [esp + 04Ch]
xor eax, eax
mov ax, word ptr [esi + 082h]
test dl, 010h
lea ecx, [eax + eax*2]
lea ecx, [ecx*4 + 02Ch]
je short loc_762560
lea ecx, [ecx + eax*4]
loc_762560:
test dl, 8
je short loc_762568
lea ecx, [ecx + eax*4]
loc_762568:
mov edx, dword ptr [ebp + 020h]
imul edx, eax
xor eax, eax
mov ax, word ptr [esi + 084h]
add edx, eax
lea ecx, [ecx + edx*8]
loc_76257c:
push 0FFFFh
push 036003h
push ecx
push 1
push ebx
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_76259e
pop edi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
loc_76259e:
xor ecx, ecx
xor edx, edx
mov cx, word ptr [esi + 080h]
mov dx, word ptr [esi + 084h]
mov dword ptr [esp + 010h], ecx
lea ecx, [esi + 06Ch]
xor eax, eax
mov dword ptr [esp + 014h], edx
mov ax, word ptr [esi + 082h]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], edx
mov eax, dword ptr [ecx + 4]
lea edx, [esi + 060h]
mov dword ptr [esp + 020h], eax
push 02Ch
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [edx]
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 02Ch], eax
mov ecx, dword ptr [edx + 4]
lea eax, [esp + 014h]
push eax
push ebx
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 03Ch], edx
mov dword ptr [esp + 044h], 0
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_762617
pop edi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
loc_762617:
test dword ptr [ebp + 8], edi
jne near ptr loc_762723
mov ax, word ptr [esi + 082h]
test ax, ax
je near ptr loc_7626f5
mov ecx, dword ptr [esi + 8]
and eax, 0FFFFh
lea eax, [eax + eax*2]
shl eax, 2
push eax
push ecx
push ebx
call near ptr _RwStreamWriteReal
add esp, 0Ch
test eax, eax
jne short loc_762655
pop edi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
loc_762655:
test byte ptr [esp + 04Ch], 010h
je short loc_762682
mov edx, dword ptr [esi + 0Ch]
xor eax, eax
mov ax, word ptr [esi + 082h]
shl eax, 2
push eax
push edx
push ebx
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_762682
pop edi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
loc_762682:
test byte ptr [esp + 04Ch], 8
je short loc_7626af
xor eax, eax
mov ax, word ptr [esi + 082h]
shl eax, 2
push eax
mov eax, dword ptr [esi + 030h]
push eax
push ebx
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_7626af
pop edi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
loc_7626af:
mov eax, dword ptr [ebp + 020h]
test eax, eax
jle short loc_7626f5
xor ebp, ebp
xor edi, edi
mov bp, word ptr [esi + 082h]
shl ebp, 3
test eax, eax
jle short loc_7626f5
lea ebx, [esi + 010h]
loc_7626cb:
mov ecx, dword ptr [ebx]
mov edx, dword ptr [esp + 044h]
push ebp
push ecx
push edx
call near ptr _RwStreamWriteReal
add esp, 0Ch
test eax, eax
je near ptr loc_762526
mov eax, dword ptr [esp + 048h]
inc edi
add ebx, 4
cmp edi, dword ptr [eax + 020h]
jl short loc_7626cb
mov ebx, dword ptr [esp + 044h]
loc_7626f5:
mov ax, word ptr [esi + 084h]
test ax, ax
je short loc_762723
mov ecx, dword ptr [esi + 4]
and eax, 0FFFFh
shl eax, 3
push eax
push ecx
push ebx
call near ptr _RwStreamWriteInt16
add esp, 0Ch
test eax, eax
jne short loc_762723
pop edi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
loc_762723:
push esi
push ebx
push offset _sectorTKList
call near ptr __rwPluginRegistryWriteDataChunks
add esp, 0Ch
neg eax
sbb eax, eax
pop edi
and eax, esi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
.text ends
end
