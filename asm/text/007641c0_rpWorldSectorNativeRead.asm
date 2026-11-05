.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpWorldSectorGetWorld:near
extern _RwD3D9CreateVertexBuffer:near
extern _RwD3D9CreateVertexDeclaration:near
extern _RwD3D9IndexBufferCreate:near
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z8_rwerroriz:near
extern __rpMaterialListGetMaterial:near
extern __rwD3D9ResourceEntryInstanceDataDestroy:near
extern unk_c9bfd4:byte
public __rpWorldSectorNativeRead
public loc_7642fa
public loc_764393
public loc_7643ab
public loc_7643f2
public loc_764406
public loc_764419
public loc_76446f
public loc_7644c4
public loc_7644c8
public loc_7644e5
public loc_7644fd
public loc_764515
public loc_76451b
public loc_764528
public loc_764535
public loc_76454b
public loc_76455c
public loc_764572
public loc_764584
public loc_7645a7
.text segment byte public use32 'CODE'
__rpWorldSectorNativeRead:
sub esp, 0D0h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 0E8h]
push edi
call near ptr _RpWorldSectorGetWorld
mov esi, dword ptr [esp + 0E8h]
mov dword ptr [esp + 02Ch], eax
lea eax, [esp + 03Ch]
lea ecx, [esp + 014h]
push eax
push ecx
push 1
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 014h
test eax, eax
je near ptr loc_7645a7
mov eax, dword ptr [esp + 038h]
cmp eax, 034000h
jb near ptr loc_764584
cmp eax, 036003h
ja near ptr loc_764584
mov ebx, 4
lea edx, [esp + 030h]
push ebx
push edx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, ebx
jne near ptr loc_7645a7
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 030h]
sub ecx, ebx
cmp eax, 9
mov dword ptr [esp + 010h], ecx
jne near ptr loc_7645a7
lea eax, [esp + 020h]
push ebx
push eax
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, ebx
jne near ptr loc_7645a7
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr ds:[_RwEngineInstance]
sub ecx, ebx
push 03050Dh
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 024h]
add ecx, 018h
push ecx
call dword ptr [edx + 0134h]
lea ebx, [edi + 034h]
mov dword ptr [esp + 02Ch], ebx
mov dword ptr [ebx], eax
mov dword ptr [eax], 0
mov eax, dword ptr [ebx]
mov dword ptr [eax + 4], 0
mov ecx, dword ptr [ebx]
mov dword ptr [ecx + 0Ch], edi
mov edx, dword ptr [ebx]
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 8], eax
mov ecx, dword ptr [ebx]
mov dword ptr [ecx + 010h], ebx
mov edx, dword ptr [ebx]
mov dword ptr [edx + 014h], offset __rwD3D9ResourceEntryInstanceDataDestroy
mov ecx, dword ptr [ebx]
mov eax, dword ptr [esp + 028h]
add ecx, 018h
push eax
push ecx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 034h]
add esp, 014h
cmp eax, ecx
jne near ptr loc_7645a7
mov edx, dword ptr [esp + 010h]
mov ebp, dword ptr [ebx]
sub edx, ecx
add ebp, 018h
mov dword ptr [esp + 010h], edx
mov ecx, 2
lea edi, [ebp + 8]
lea eax, [ebp + 010h]
mov dword ptr [edi], 0
loc_7642fa:
mov dword ptr [eax], 0
add eax, 010h
dec ecx
jne short loc_7642fa
lea edx, [esp + 03Ch]
push 4
push edx
push esi
mov dword ptr [ebp + 034h], 0
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 4
jne near ptr loc_7645a7
mov ecx, dword ptr [esp + 010h]
sub ecx, eax
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esp + 010h], ecx
lea ecx, [eax*8]
lea edx, [eax*8]
lea eax, [esp + 040h]
push edx
push eax
push esi
mov dword ptr [esp + 028h], ecx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 028h]
add esp, 0Ch
cmp eax, ecx
jne near ptr loc_7645a7
mov edx, dword ptr [esp + 010h]
lea eax, [ebp + 034h]
sub edx, ecx
lea ecx, [esp + 040h]
push eax
push ecx
mov dword ptr [esp + 018h], edx
call near ptr _RwD3D9CreateVertexDeclaration
mov eax, dword ptr [ebp + 038h]
xor esi, esi
add esp, 8
cmp eax, esi
je short loc_7643ab
push edi
push eax
call near ptr _RwD3D9IndexBufferCreate
add esp, 8
test eax, eax
jne short loc_7643ab
loc_764393:
mov edx, dword ptr [ebx]
push edx
call near ptr __rwD3D9ResourceEntryInstanceDataDestroy
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0D0h
ret
loc_7643ab:
mov eax, dword ptr [edi]
cmp eax, esi
je short loc_764406
lea edx, [esp + 018h]
push esi
push edx
mov dword ptr [esp + 020h], esi
mov ecx, dword ptr [eax]
push esi
push esi
push eax
mov dword ptr [esp + 028h], esi
call dword ptr [ecx + 02Ch]
mov esi, dword ptr [ebp + 038h]
mov eax, dword ptr [esp + 018h]
add esi, esi
test eax, eax
je short loc_7643f2
push esi
push eax
mov eax, dword ptr [esp + 0ECh]
push eax
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [edi]
add esp, 0Ch
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 030h]
loc_7643f2:
mov eax, dword ptr [esp + 014h]
cmp eax, esi
jne short loc_764393
mov ecx, dword ptr [esp + 010h]
sub ecx, eax
xor esi, esi
mov dword ptr [esp + 010h], ecx
loc_764406:
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 01Ch], esi
mov dword ptr [esp + 014h], 1
lea esi, [ebp + 010h]
loc_764419:
mov eax, dword ptr [esp + 0E4h]
push 010h
push esi
push eax
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 010h
jne near ptr loc_7644e5
cmp dword ptr [esi], 0
je near ptr loc_7644c8
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 8]
inc edi
lea ecx, [esi + 4]
mov dword ptr [esp + 018h], edi
mov edi, dword ptr [ebp + 03Ch]
imul edi, eax
push ecx
push esi
push edi
push eax
mov byte ptr [esi + 0Eh], 1
call near ptr _RwD3D9CreateVertexBuffer
add esp, 010h
test eax, eax
jne short loc_76446f
mov eax, dword ptr [esp + 014h]
test eax, eax
jne short loc_7644c8
loc_76446f:
mov eax, dword ptr [esi]
lea edx, [esp + 034h]
push 0800h
push edx
mov edx, dword ptr [esi + 4]
mov ecx, dword ptr [eax]
push edi
push edx
push eax
mov dword ptr [esp + 028h], 1
call dword ptr [ecx + 02Ch]
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 0E4h]
push edi
push eax
push ecx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ebx, eax
mov eax, dword ptr [esi]
add esp, 0Ch
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 030h]
cmp ebx, edi
jne short loc_7644c4
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
sub eax, ebx
mov dword ptr [esp + 010h], eax
loc_7644c4:
mov ebx, dword ptr [esp + 024h]
loc_7644c8:
mov eax, dword ptr [esp + 01Ch]
add esi, 010h
inc eax
cmp eax, 2
mov dword ptr [esp + 01Ch], eax
jb near ptr loc_764419
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_7644fd
loc_7644e5:
mov eax, dword ptr [ebx]
push eax
call near ptr __rwD3D9ResourceEntryInstanceDataDestroy
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0D0h
ret
loc_7644fd:
mov ecx, dword ptr [esp + 018h]
mov eax, 1
cmp ecx, eax
jbe short loc_764528
test byte ptr ds:[unk_c9bfd4], al
je short loc_764515
mov dword ptr [ebp + 030h], eax
loc_764515:
mov ecx, dword ptr [ebp + 4]
lea eax, [ebp + 054h]
loc_76451b:
mov edx, dword ptr [eax - 010h]
mov dword ptr [eax], edx
add eax, 024h
dec ecx
jne short loc_76451b
jmp short loc_76454b
loc_764528:
mov esi, dword ptr [ebp + 4]
mov dword ptr [ebp + 030h], 0
lea ecx, [ebp + 054h]
loc_764535:
mov eax, dword ptr [ebp + 014h]
xor edx, edx
div dword ptr [ebp + 018h]
mov edi, dword ptr [ecx - 010h]
add ecx, 024h
add eax, edi
dec esi
mov dword ptr [ecx - 024h], eax
jne short loc_764535
loc_76454b:
mov esi, dword ptr [ebp + 4]
test esi, esi
je short loc_764572
mov eax, dword ptr [esp + 028h]
add ebp, 048h
lea edi, [eax + 010h]
loc_76455c:
mov ecx, dword ptr [ebp]
push ecx
push edi
call near ptr __rpMaterialListGetMaterial
mov dword ptr [ebp], eax
add esp, 8
add ebp, 024h
dec esi
jne short loc_76455c
loc_764572:
mov eax, dword ptr [esp + 0E8h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0D0h
ret
loc_764584:
push 080000004h
mov dword ptr [esp + 02Ch], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 02Ch]
mov dword ptr [esp + 030h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7645a7:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0D0h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
