.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern _SortPolygons:near
extern _TriStripJoin:near
extern _TriStripStripTris:near
extern __rpMeshHeaderCreate:near
extern __rwFreeListCreate:near
extern _qsort:near
extern unk_c9b8c0:byte
public _TriStripMeshGenerate
public loc_759215
public loc_759229
public loc_759258
public loc_759266
public loc_75926b
public loc_7592ea
public loc_7592ee
public loc_75931c
public loc_759320
public loc_75933c
public loc_759396
public loc_7593c1
public loc_7593e6
public loc_759418
public loc_75944b
public loc_75945f
public loc_759486
public loc_7594c4
public loc_7594e5
public loc_759528
public loc_75953d
public loc_759590
public loc_759594
public loc_7595ff
public loc_759638
.text segment byte public use32 'CODE'
_TriStripMeshGenerate:
sub esp, 01Ch
push ebp
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 028h]
push 010502h
mov dword ptr [esp + 018h], 0
mov eax, dword ptr [esi + 4]
shl eax, 2
push eax
call dword ptr [ecx + 0134h]
mov ebp, eax
add esp, 8
xor eax, eax
mov dword ptr [esp + 01Ch], ebp
test ebp, ebp
je near ptr loc_759638
mov ecx, dword ptr [esi + 4]
test ecx, ecx
jbe short loc_759229
xor ecx, ecx
loc_759215:
mov edx, dword ptr [esi + 8]
add edx, ecx
add ecx, 014h
mov dword ptr [ebp + eax*4], edx
mov edx, dword ptr [esi + 4]
inc eax
cmp eax, edx
jb short loc_759215
loc_759229:
mov eax, dword ptr [esi + 4]
push ebx
push edi
push offset _SortPolygons
push 4
push eax
push ebp
call near ptr _qsort
mov ebx, dword ptr [esi + 4]
add esp, 010h
cmp ebx, 2
mov edi, 1
jb short loc_75926b
mov ecx, dword ptr [ebp]
cmp ebx, edi
mov edx, dword ptr [ecx + 8]
mov ecx, edi
jbe short loc_75926b
loc_759258:
mov eax, dword ptr [ebp + ecx*4]
mov eax, dword ptr [eax + 8]
cmp eax, edx
je short loc_759266
mov edx, eax
inc edi
loc_759266:
inc ecx
cmp ecx, ebx
jb short loc_759258
loc_75926b:
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [edi*4]
push 01010502h
push ecx
call dword ptr [edx + 0134h]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [esp + 018h], eax
lea eax, [edi + edi*2]
push 010502h
shl eax, 2
push eax
call dword ptr [ecx + 0134h]
mov edx, dword ptr [ebp]
mov ecx, eax
add esp, 010h
mov dword ptr [esp + 028h], ecx
mov eax, dword ptr [edx + 8]
lea ebx, [ecx + 4]
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx], 0
mov dword ptr [ebx], 0
mov eax, dword ptr [esi + 4]
cmp eax, 2
mov edi, 1
mov dword ptr [esp + 020h], ebx
jb short loc_75933c
dec eax
mov dword ptr [esp + 014h], 0
test eax, eax
jbe short loc_75933c
mov eax, ebx
lea ebx, [ebp + 4]
mov dword ptr [esp + 018h], ebx
jmp short loc_7592ee
loc_7592ea:
mov ebx, dword ptr [esp + 018h]
loc_7592ee:
mov edx, dword ptr [ebx]
mov ebx, dword ptr [ebx - 4]
mov edx, dword ptr [edx + 8]
cmp dword ptr [ebx + 8], edx
je short loc_75931c
mov dword ptr [eax + 010h], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 8], 0
lea ebx, [edx + 1]
mov dword ptr [eax + 0Ch], ebx
mov ebx, edx
sub ebx, dword ptr [eax]
inc ebx
inc edi
mov dword ptr [eax], ebx
add eax, 0Ch
jmp short loc_759320
loc_75931c:
mov edx, dword ptr [esp + 014h]
loc_759320:
mov ebx, dword ptr [esp + 018h]
inc edx
add ebx, 4
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], ebx
mov ebx, dword ptr [esi + 4]
dec ebx
cmp edx, ebx
jb short loc_7592ea
mov ebx, dword ptr [esp + 020h]
loc_75933c:
mov edx, dword ptr [esi + 4]
lea eax, [edi + edi*2]
push 010502h
push 4
lea ecx, [ecx + eax*4 - 8]
mov eax, dword ptr [ecx]
sub edx, eax
mov eax, 0CCCCCCCDh
mov dword ptr [ecx], edx
mul dword ptr [esi + 4]
shr edx, 3
add edx, 5
push edx
push 010h
call near ptr __rwFreeListCreate
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9b8c0]
add esp, 010h
mov dword ptr [esp + 018h], ebp
mov dword ptr [edx + ecx*1 + 4], eax
mov dword ptr [esp + 030h], 0
test edi, edi
jbe near ptr loc_7594e5
mov ebp, ebx
mov dword ptr [esp + 014h], edi
loc_759396:
mov eax, dword ptr [ebp]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 010502h
lea eax, [eax + eax*4]
shl eax, 2
push eax
call dword ptr [ecx + 0134h]
mov ecx, dword ptr [ebp]
mov ebx, eax
add esp, 8
xor eax, eax
test ecx, ecx
jbe short loc_7593e6
mov edx, ebx
loc_7593c1:
mov esi, dword ptr [esp + 018h]
mov ecx, 5
mov edi, edx
add edx, 014h
mov esi, dword ptr [esi]
rep movsd
mov ecx, dword ptr [esp + 018h]
add ecx, 4
inc eax
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [ebp]
cmp eax, ecx
jb short loc_7593c1
loc_7593e6:
mov edx, dword ptr [esp + 034h]
mov ecx, dword ptr [ebp]
lea eax, [esp + 030h]
push edx
push eax
push ecx
push ebx
call near ptr _TriStripStripTris
mov edx, dword ptr [esp + 048h]
lea eax, [esp + 040h]
push edx
push eax
call near ptr _TriStripJoin
mov esi, dword ptr [esp + 048h]
add esp, 018h
test esi, esi
je near ptr loc_7594c4
loc_759418:
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr ds:[_RwEngineInstance]
push 010502h
lea eax, [ecx + ecx*1 + 0Ch]
push eax
call dword ptr [edx + 0134h]
mov ecx, dword ptr [ebp + 4]
add esp, 8
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [esi + 4]
lea ecx, [eax + 0Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [eax], ecx
xor ecx, ecx
test edx, edx
jbe short loc_75945f
loc_75944b:
mov edx, dword ptr [esi]
mov edi, dword ptr [eax]
mov dx, word ptr [edx + ecx*2]
mov word ptr [edi + ecx*2], dx
mov edx, dword ptr [eax + 4]
inc ecx
cmp ecx, edx
jb short loc_75944b
loc_75945f:
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 010h]
mov edx, ecx
and edx, 0FFFFh
inc ecx
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [edi + edx*4], eax
mov esi, dword ptr [esi + 0Ch]
test esi, esi
jne short loc_759418
mov esi, dword ptr [esp + 030h]
test esi, esi
je short loc_7594c4
loc_759486:
mov eax, dword ptr [esi + 0Ch]
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [esp + 030h], eax
mov ecx, dword ptr [esi]
push ecx
call dword ptr [edx + 0138h]
mov dword ptr [esi], 0
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9b8c0]
push esi
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0148h]
mov esi, dword ptr [esp + 03Ch]
add esp, 0Ch
test esi, esi
jne short loc_759486
loc_7594c4:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [eax + 0138h]
mov eax, dword ptr [esp + 018h]
add esp, 4
add ebp, 0Ch
dec eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_759396
loc_7594e5:
mov ecx, dword ptr ds:[unk_c9b8c0]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1 + 4]
push eax
call near ptr _RwFreeListDestroy
mov ebx, dword ptr [esp + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9b8c0]
mov edi, ebx
add esp, 4
xor ecx, ecx
xor ebp, ebp
and edi, 0FFFFh
mov dword ptr [eax + edx*1 + 4], ecx
mov eax, 010h
mov dword ptr [esp + 038h], edi
jbe short loc_75953d
loc_759528:
mov edx, dword ptr [esp + 010h]
mov edx, dword ptr [edx + ecx*4]
mov edx, dword ptr [edx + 4]
add ebp, edx
inc ecx
cmp ecx, edi
lea eax, [eax + edx*2 + 0Ch]
jb short loc_759528
loc_75953d:
push eax
call near ptr __rpMeshHeaderCreate
mov esi, eax
add esp, 4
mov dword ptr [esp + 020h], esi
mov dword ptr [esi], 1
mov word ptr [esi + 4], bx
mov eax, dword ptr ds:[unk_c9b8c0]
mov ecx, dword ptr ds:[_RwEngineInstance]
xor ebx, ebx
mov dx, word ptr [eax + ecx*1]
mov dword ptr [esi + 0Ch], ebx
mov word ptr [esi + 6], dx
mov dword ptr [esi + 8], ebp
mov eax, dword ptr ds:[unk_c9b8c0]
mov ecx, dword ptr ds:[_RwEngineInstance]
lea ebp, [esi + 010h]
inc word ptr [eax + ecx*1]
lea eax, [edi + edi*2]
cmp edi, ebx
lea edx, [ebp + eax*4]
jbe short loc_7595ff
jmp short loc_759594
loc_759590:
mov edx, dword ptr [esp + 034h]
loc_759594:
mov eax, dword ptr [esp + 010h]
mov dword ptr [ebp], edx
mov edi, edx
add ebp, 0Ch
mov ecx, dword ptr [eax + ebx*4]
mov ecx, dword ptr [ecx + 4]
mov dword ptr [ebp - 8], ecx
mov ecx, dword ptr [eax + ebx*4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [ebp - 4], ecx
mov eax, dword ptr [eax + ebx*4]
mov ecx, dword ptr [eax + 4]
mov esi, dword ptr [eax]
add ecx, ecx
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp - 8]
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + ebx*4]
lea edx, [edx + ecx*2]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
mov dword ptr [esp + 038h], edx
call dword ptr [ecx + 0138h]
mov eax, dword ptr [esp + 03Ch]
add esp, 4
mov dword ptr [esi + ebx*4], 0
inc ebx
cmp ebx, eax
jb short loc_759590
mov esi, dword ptr [esp + 020h]
loc_7595ff:
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 0Ch
mov eax, esi
pop edi
pop ebx
loc_759638:
pop esi
pop ebp
add esp, 01Ch
ret
db 090h,090h
.text ends
end
