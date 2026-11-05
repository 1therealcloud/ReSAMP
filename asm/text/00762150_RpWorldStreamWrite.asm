.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PlaneSectorStreamGetSize:near
extern _PlaneSectorStreamWrite:near
extern _WorldSectorStreamWrite:near
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern __rpMaterialListStreamGetSize:near
extern __rpMaterialListStreamWrite:near
extern __rwPluginRegistryGetSize:near
extern __rwPluginRegistryWriteDataChunks:near
extern __rwStreamWriteVersionedChunkHeader:near
extern _sectorTKList:byte
extern _worldTKList:byte
extern fMinusOne:byte
extern sub_762440:near
public _RpWorldStreamWrite
public loc_7621b4
public loc_7621bc
public loc_7621d0
public loc_7621e9
public loc_762216
public loc_76222a
public loc_762259
public loc_76226c
public loc_762274
public loc_7622af
public loc_7622d5
public loc_7622e4
public loc_762307
public loc_762323
public loc_7623c4
public loc_7623e0
public loc_762404
public loc_76241b
.text segment byte public use32 'CODE'
_RpWorldStreamWrite:
sub esp, 014Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 0158h]
push esi
push edi
mov eax, dword ptr [ebp + 8]
mov dword ptr [esp + 010h], eax
lea eax, [ebp + 010h]
push eax
call near ptr __rpMaterialListStreamGetSize
mov ebx, dword ptr [ebp + 01Ch]
mov edi, eax
add esp, 4
add edi, 058h
mov eax, dword ptr [ebx]
mov dword ptr [esp + 014h], edi
test eax, eax
jge short loc_7621e9
mov eax, dword ptr [ebp + 8]
mov esi, 02Ch
test eax, 01000000h
jne short loc_7621d0
xor eax, eax
mov ax, word ptr [ebx + 082h]
lea ecx, [eax + eax*2]
lea esi, [ecx*4 + 02Ch]
mov cl, byte ptr [esp + 010h]
test cl, 010h
je short loc_7621b4
lea esi, [esi + eax*4]
loc_7621b4:
test cl, 8
je short loc_7621bc
lea esi, [esi + eax*4]
loc_7621bc:
mov edx, dword ptr [ebp + 020h]
imul edx, eax
xor eax, eax
mov ax, word ptr [ebx + 084h]
add edx, eax
lea esi, [esi + edx*8]
loc_7621d0:
push ebx
push offset _sectorTKList
call near ptr __rwPluginRegistryGetSize
add esp, 8
add eax, esi
lea esi, [edi + eax*1 + 024h]
jmp near ptr loc_762274
loc_7621e9:
mov edi, dword ptr [ebx + 8]
cmp dword ptr [edi], 0
jge short loc_762216
mov ecx, dword ptr [esp + 010h]
push ecx
push ebp
push edi
call near ptr sub_762440
mov esi, eax
push edi
push offset _sectorTKList
add esi, 0Ch
call near ptr __rwPluginRegistryGetSize
add esp, 014h
lea edi, [eax + esi*1 + 03Ch]
jmp short loc_76222a
loc_762216:
mov edx, dword ptr [esp + 010h]
push edx
push ebp
push edi
call near ptr _PlaneSectorStreamGetSize
mov edi, eax
add esp, 0Ch
add edi, 030h
loc_76222a:
mov ebx, dword ptr [ebx + 0Ch]
cmp dword ptr [ebx], 0
jge short loc_762259
mov eax, dword ptr [esp + 010h]
push eax
push ebp
push ebx
call near ptr sub_762440
mov esi, eax
push ebx
push offset _sectorTKList
add esi, 0Ch
call near ptr __rwPluginRegistryGetSize
add esp, 014h
add eax, esi
lea eax, [edi + eax*1 + 018h]
jmp short loc_76226c
loc_762259:
mov ecx, dword ptr [esp + 010h]
push ecx
push ebp
push ebx
call near ptr _PlaneSectorStreamGetSize
add esp, 0Ch
lea eax, [edi + eax*1 + 0Ch]
loc_76226c:
mov edx, dword ptr [esp + 014h]
lea esi, [edx + eax*1 + 0Ch]
loc_762274:
push ebp
push offset _worldTKList
call near ptr __rwPluginRegistryGetSize
lea eax, [esi + eax*1 + 0Ch]
mov esi, dword ptr [esp + 016Ch]
push 0FFFFh
push 036003h
push eax
push 0Bh
push esi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 01Ch
test eax, eax
jne short loc_7622af
pop edi
pop esi
pop ebp
pop ebx
add esp, 014Ch
ret
loc_7622af:
push 0FFFFh
push 036003h
push 040h
push 1
push esi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_7622d5
pop edi
pop esi
pop ebp
pop ebx
add esp, 014Ch
ret
loc_7622d5:
mov eax, dword ptr [ebp + 01Ch]
xor edx, edx
xor ecx, ecx
xor esi, esi
xor edi, edi
mov dword ptr [esp + 014h], edx
loc_7622e4:
cmp dword ptr [eax], 0
jge short loc_762307
xor ebx, ebx
inc edx
mov bx, word ptr [eax + 084h]
add esi, ebx
xor ebx, ebx
mov bx, word ptr [eax + 082h]
mov eax, dword ptr [esp + ecx*4 + 05Ch]
add edi, ebx
dec ecx
jmp short loc_762323
loc_762307:
mov ebx, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], eax
inc ebx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 014h], ebx
mov ebx, dword ptr [esp + 018h]
inc ecx
mov ebx, dword ptr [ebx + 0Ch]
mov dword ptr [esp + ecx*4 + 05Ch], ebx
loc_762323:
test ecx, ecx
jge short loc_7622e4
mov eax, dword ptr [ebp + 020h]
mov ebx, dword ptr [esp + 010h]
fld dword ptr [ebp + 044h]
and eax, 0FFh
xor ecx, ecx
or ah, 040h
push 040h
shl eax, 010h
or eax, ebx
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 044h], eax
mov eax, dword ptr [ebp + 01Ch]
cmp dword ptr [eax], ecx
mov eax, dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
fld dword ptr [ebp + 048h]
fmul dword ptr ds:[fMinusOne]
setl cl
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 034h], edi
fstp dword ptr [esp + 028h]
fld dword ptr [ebp + 04Ch]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 030h], esi
lea esi, [ebp + 050h]
mov ecx, 6
lea edi, [esp + 048h]
fstp dword ptr [esp + 02Ch]
mov dword ptr [esp + 038h], eax
mov dword ptr [esp + 03Ch], edx
mov dword ptr [esp + 040h], 0
rep movsd
mov esi, dword ptr [esp + 0168h]
lea ecx, [esp + 020h]
push ecx
push esi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_7623c4
pop edi
pop esi
pop ebp
pop ebx
add esp, 014Ch
ret
loc_7623c4:
lea eax, [ebp + 010h]
push esi
push eax
call near ptr __rpMaterialListStreamWrite
add esp, 8
test eax, eax
jne short loc_7623e0
pop edi
pop esi
pop ebp
pop ebx
add esp, 014Ch
ret
loc_7623e0:
mov eax, dword ptr [ebp + 01Ch]
push ebx
push ebp
push esi
mov ecx, dword ptr [eax]
push eax
test ecx, ecx
jge short loc_762404
call near ptr _WorldSectorStreamWrite
add esp, 010h
test eax, eax
jne short loc_76241b
pop edi
pop esi
pop ebp
pop ebx
add esp, 014Ch
ret
loc_762404:
call near ptr _PlaneSectorStreamWrite
add esp, 010h
test eax, eax
jne short loc_76241b
pop edi
pop esi
pop ebp
pop ebx
add esp, 014Ch
ret
loc_76241b:
push ebp
push esi
push offset _worldTKList
call near ptr __rwPluginRegistryWriteDataChunks
add esp, 0Ch
neg eax
sbb eax, eax
pop edi
and eax, ebp
pop esi
pop ebp
pop ebx
add esp, 014Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
