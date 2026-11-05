.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _SortPolygons:near
extern _SortPolygonsInTriListMesh:near
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern __rpMeshHeaderCreate:near
extern __rpMeshHeaderForAllMeshes:near
extern _qsort:near
extern unk_c9b8c0:byte
public __rpTriListMeshGenerate
public loc_75d56b
public loc_75d57e
public loc_75d5aa
public loc_75d5b7
public loc_75d5bc
public loc_75d61a
public loc_75d667
public loc_75d68b
public loc_75d6ed
.text segment byte public use32 'CODE'
__rpTriListMeshGenerate:
sub esp, 8
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
push esi
mov eax, dword ptr [ebx + 4]
push edi
shl eax, 2
push 010502h
push eax
call dword ptr [ecx + 0134h]
mov edi, eax
add esp, 8
test edi, edi
je near ptr loc_75d6ed
mov ecx, dword ptr [ebx + 4]
xor eax, eax
test ecx, ecx
jbe short loc_75d57e
xor ecx, ecx
loc_75d56b:
mov edx, dword ptr [ebx + 8]
add edx, ecx
add ecx, 014h
mov dword ptr [edi + eax*4], edx
mov edx, dword ptr [ebx + 4]
inc eax
cmp eax, edx
jb short loc_75d56b
loc_75d57e:
mov eax, dword ptr [ebx + 4]
push offset _SortPolygons
push 4
push eax
push edi
call near ptr _qsort
mov ecx, dword ptr [ebx + 4]
add esp, 010h
cmp ecx, 2
mov ebp, 1
jb short loc_75d5bc
mov edx, dword ptr [edi]
cmp ecx, ebp
mov esi, dword ptr [edx + 8]
mov edx, ebp
jbe short loc_75d5bc
loc_75d5aa:
mov eax, dword ptr [edi + edx*4]
mov eax, dword ptr [eax + 8]
cmp eax, esi
je short loc_75d5b7
mov esi, eax
inc ebp
loc_75d5b7:
inc edx
cmp edx, ecx
jb short loc_75d5aa
loc_75d5bc:
lea eax, [ecx + ebp*2]
lea ecx, [eax + eax*2]
lea eax, [ecx + ecx*1 + 010h]
push eax
mov dword ptr [esp + 020h], eax
call near ptr __rpMeshHeaderCreate
mov esi, eax
xor edx, edx
add esp, 4
cmp esi, edx
jne short loc_75d61a
mov edx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [edx + 0138h]
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 014h], 2
push eax
push 080000013h
call near ptr _Z8_rwerroriz
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 020h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 010h
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_75d61a:
mov dword ptr [esi], edx
mov word ptr [esi + 4], 1
mov eax, dword ptr ds:[unk_c9b8c0]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov ax, word ptr [eax + ecx*1]
mov dword ptr [esi + 0Ch], edx
mov word ptr [esi + 6], ax
mov eax, dword ptr [ebx + 4]
lea ecx, [eax + eax*2]
mov dword ptr [esi + 8], ecx
mov eax, dword ptr ds:[unk_c9b8c0]
mov ecx, dword ptr ds:[_RwEngineInstance]
inc word ptr [eax + ecx*1]
lea eax, [esi + 010h]
lea ecx, [ebp + ebp*2]
mov dword ptr [eax + 4], edx
mov ebp, dword ptr [edi]
lea ecx, [eax + ecx*4]
mov ebp, dword ptr [ebp + 8]
mov dword ptr [eax], ecx
mov dword ptr [eax + 8], ebp
loc_75d667:
mov ebp, dword ptr [edi + edx*4]
mov ebp, dword ptr [ebp + 8]
cmp ebp, dword ptr [eax + 8]
je short loc_75d68b
add eax, 0Ch
mov dword ptr [eax + 4], 0
mov ebp, dword ptr [edi + edx*4]
mov ebp, dword ptr [ebp + 8]
mov dword ptr [eax], ecx
mov dword ptr [eax + 8], ebp
inc word ptr [esi + 4]
loc_75d68b:
mov ebp, dword ptr [edi + edx*4]
add ecx, 2
add ecx, 2
mov bp, word ptr [ebp]
mov word ptr [ecx - 4], bp
mov ebp, dword ptr [edi + edx*4]
add ecx, 2
mov bp, word ptr [ebp + 2]
mov word ptr [ecx - 4], bp
mov ebp, dword ptr [edi + edx*4]
mov bp, word ptr [ebp + 4]
mov word ptr [ecx - 2], bp
mov ebp, dword ptr [eax + 4]
add ebp, 3
inc edx
mov dword ptr [eax + 4], ebp
mov ebp, dword ptr [ebx + 4]
cmp edx, ebp
jb short loc_75d667
push 0
push offset _SortPolygonsInTriListMesh
push esi
call near ptr __rpMeshHeaderForAllMeshes
mov edx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [edx + 0138h]
add esp, 010h
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_75d6ed:
mov eax, dword ptr [ebx + 4]
mov dword ptr [esp + 010h], 2
shl eax, 2
push eax
push 080000013h
call near ptr _Z8_rwerroriz
lea ecx, [esp + 018h]
mov dword ptr [esp + 01Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
