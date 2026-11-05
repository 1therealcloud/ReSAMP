.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern _SortPolygons:near
extern _TriStripBinEntryArrayCreate:near
extern _TriStripFollow:near
extern _TriStripJoin:near
extern _TriStripMarkTriUsed:near
extern __rpMeshHeaderCreate:near
extern __rwFreeListCreate:near
extern _qsort:near
extern unk_c9b8c0:byte
public _BuildMeshGenerateExhaustiveTriStrip
public loc_75a9a5
public loc_75a9b8
public loc_75a9e6
public loc_75a9f3
public loc_75a9f8
public loc_75aa78
public loc_75aa7c
public loc_75aaae
public loc_75aab5
public loc_75aad4
public loc_75ab31
public loc_75ab68
public loc_75ab8b
public loc_75abe9
public loc_75abeb
public loc_75ac09
public loc_75ac26
public loc_75acbf
public loc_75ad56
public loc_75ad5f
public loc_75ad83
public loc_75ad93
public loc_75ad95
public loc_75adc2
public loc_75adc4
public loc_75add9
public loc_75addb
public loc_75ade7
public loc_75ae1b
public loc_75ae2b
public loc_75ae39
public loc_75aec6
public loc_75aede
public loc_75af13
public loc_75af1f
public loc_75af29
public loc_75af31
public loc_75afcb
public loc_75afcd
public loc_75afe2
public loc_75afe4
public loc_75b046
public loc_75b0b0
public loc_75b0d8
public loc_75b0ff
public loc_75b16f
public loc_75b173
public loc_75b189
public loc_75b1f5
public loc_75b20f
public loc_75b22a
public loc_75b24a
public loc_75b292
public loc_75b2cb
public loc_75b2e0
public loc_75b2fb
public loc_75b33a
public loc_75b367
public loc_75b3b1
public loc_75b3c2
public loc_75b41d
public loc_75b494
public loc_75b4cf
.text segment byte public use32 'CODE'
_BuildMeshGenerateExhaustiveTriStrip:
sub esp, 06Ch
push ebx
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 078h]
push 030502h
mov dword ptr [esp + 038h], 0
mov eax, dword ptr [esi + 4]
shl eax, 2
push eax
call dword ptr [ecx + 0134h]
mov ebx, eax
add esp, 8
xor eax, eax
mov dword ptr [esp + 054h], ebx
test ebx, ebx
je near ptr loc_75b4cf
mov ecx, dword ptr [esi + 4]
test ecx, ecx
jbe short loc_75a9b8
xor ecx, ecx
loc_75a9a5:
mov edx, dword ptr [esi + 8]
add edx, ecx
add ecx, 014h
mov dword ptr [ebx + eax*4], edx
mov edx, dword ptr [esi + 4]
inc eax
cmp eax, edx
jb short loc_75a9a5
loc_75a9b8:
mov eax, dword ptr [esi + 4]
push ebp
push edi
push offset _SortPolygons
push 4
push eax
push ebx
call near ptr _qsort
mov ebp, dword ptr [esi + 4]
add esp, 010h
cmp ebp, 2
mov edi, 1
jb short loc_75a9f8
mov ecx, dword ptr [ebx]
cmp ebp, edi
mov edx, dword ptr [ecx + 8]
mov ecx, edi
jbe short loc_75a9f8
loc_75a9e6:
mov eax, dword ptr [ebx + ecx*4]
mov eax, dword ptr [eax + 8]
cmp eax, edx
je short loc_75a9f3
mov edx, eax
inc edi
loc_75a9f3:
inc ecx
cmp ecx, ebp
jb short loc_75a9e6
loc_75a9f8:
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [edi*4]
push 01010502h
push ecx
call dword ptr [edx + 0134h]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [esp + 028h], eax
lea eax, [edi + edi*2]
push 010502h
shl eax, 2
push eax
call dword ptr [ecx + 0134h]
mov edx, dword ptr [ebx]
lea ebp, [eax + 4]
add esp, 010h
mov dword ptr [esp + 060h], eax
mov ecx, dword ptr [edx + 8]
mov dword ptr [ebp], 0
mov dword ptr [eax + 8], ecx
mov dword ptr [eax], 0
mov ecx, dword ptr [esi + 4]
mov edi, 1
cmp ecx, 2
mov dword ptr [esp + 050h], ebp
jb short loc_75aad4
dec ecx
mov dword ptr [esp + 080h], 0
test ecx, ecx
jbe short loc_75aad4
mov ecx, ebp
lea ebp, [ebx + 4]
mov dword ptr [esp + 024h], ebp
jmp short loc_75aa7c
loc_75aa78:
mov ebp, dword ptr [esp + 024h]
loc_75aa7c:
mov edx, dword ptr [ebp]
mov ebp, dword ptr [ebp - 4]
mov edx, dword ptr [edx + 8]
cmp dword ptr [ebp + 8], edx
je short loc_75aaae
mov dword ptr [ecx + 010h], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [ecx + 8], 0
lea ebp, [edx + 1]
mov dword ptr [ecx + 0Ch], ebp
mov ebp, edx
sub ebp, dword ptr [ecx]
inc ebp
inc edi
mov dword ptr [ecx], ebp
add ecx, 0Ch
jmp short loc_75aab5
loc_75aaae:
mov edx, dword ptr [esp + 080h]
loc_75aab5:
mov ebp, dword ptr [esp + 024h]
inc edx
add ebp, 4
mov dword ptr [esp + 080h], edx
mov dword ptr [esp + 024h], ebp
mov ebp, dword ptr [esi + 4]
dec ebp
cmp edx, ebp
jb short loc_75aa78
mov ebp, dword ptr [esp + 050h]
loc_75aad4:
mov edx, dword ptr [esi + 4]
lea ecx, [edi + edi*2]
push 010502h
push 4
lea eax, [eax + ecx*4 - 8]
sub edx, dword ptr [eax]
mov dword ptr [eax], edx
mov eax, 0CCCCCCCDh
mul dword ptr [esi + 4]
shr edx, 3
add edx, 5
push edx
push 010h
call near ptr __rwFreeListCreate
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9b8c0]
add esp, 010h
mov dword ptr [esp + 040h], ebx
test edi, edi
mov dword ptr [edx + ecx*1 + 4], eax
mov dword ptr [esp + 080h], 0
jbe near ptr loc_75b367
mov dword ptr [esp + 024h], ebp
mov dword ptr [esp + 050h], edi
loc_75ab31:
mov ebp, dword ptr [esp + 024h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 010502h
mov eax, dword ptr [ebp]
lea eax, [eax + eax*4]
shl eax, 2
push eax
call dword ptr [ecx + 0134h]
mov ecx, dword ptr [ebp]
xor edi, edi
add esp, 8
xor edx, edx
cmp ecx, edi
mov dword ptr [esp + 01Ch], eax
jbe short loc_75ab8b
mov ebx, eax
mov eax, dword ptr [esp + 040h]
loc_75ab68:
mov esi, dword ptr [eax]
mov ecx, 5
mov edi, ebx
add eax, 4
rep movsd
mov ecx, dword ptr [ebp]
inc edx
add ebx, 014h
cmp edx, ecx
jb short loc_75ab68
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [esp + 01Ch]
xor edi, edi
loc_75ab8b:
mov ebx, dword ptr [ebp]
push eax
lea edx, [esp + 050h]
lea eax, [esp + 068h]
push edx
push eax
push ebx
mov dword ptr [esp + 040h], ebx
mov dword ptr [esp + 05Ch], edi
mov dword ptr [esp + 028h], edi
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 03Ch], edi
mov dword ptr [esp + 07Ch], edi
mov dword ptr [esp + 080h], edi
mov dword ptr [esp + 084h], edi
mov dword ptr [esp + 088h], edi
mov dword ptr [esp + 074h], edi
mov dword ptr [esp + 078h], edi
call near ptr _TriStripBinEntryArrayCreate
mov ebp, eax
add esp, 010h
xor eax, eax
cmp ebx, edi
mov dword ptr [esp + 038h], ebp
jbe short loc_75ac26
jmp short loc_75abeb
loc_75abe9:
xor edi, edi
loc_75abeb:
mov esi, dword ptr [ebp + eax*4]
xor ecx, ecx
mov cl, byte ptr [esi + 020h]
mov edx, dword ptr [esp + ecx*4 + 06Ch]
mov dword ptr [esi + 010h], edx
mov ecx, dword ptr [ebp + eax*4]
mov edx, dword ptr [ecx + 010h]
cmp edx, edi
je short loc_75ac09
mov dword ptr [edx + 014h], ecx
loc_75ac09:
mov esi, dword ptr [ebp + eax*4]
xor ecx, ecx
inc eax
mov cl, byte ptr [esi + 020h]
cmp eax, ebx
mov dword ptr [esi + 014h], 0
mov dword ptr [esp + ecx*4 + 06Ch], esi
jb short loc_75abe9
mov edi, dword ptr [esp + 06Ch]
loc_75ac26:
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9b8c0]
push 010502h
mov ecx, dword ptr [edx + eax*1 + 4]
push ecx
call dword ptr [eax + 0144h]
mov ebp, eax
lea eax, [ebx + ebx*1 + 2]
push 010502h
mov dword ptr [ebp + 8], eax
mov dword ptr [ebp + 4], 0
mov edx, dword ptr ds:[_RwEngineInstance]
shl eax, 2
push eax
mov dword ptr [esp + 058h], eax
call dword ptr [edx + 0134h]
mov dword ptr [ebp], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9b8c0]
push 010502h
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
lea eax, [ebx + ebx*1 + 2]
push 010502h
mov dword ptr [esp + 050h], esi
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esp + 064h]
mov dword ptr [esi + 4], 0
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0134h]
add esp, 020h
mov dword ptr [esi], eax
test ebx, ebx
jbe near ptr loc_75b189
loc_75acbf:
test edi, edi
je near ptr loc_75ad5f
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9b8c0]
mov ebx, dword ptr [edi]
push 030502h
mov ecx, dword ptr [edx + eax*1 + 4]
push ecx
call dword ptr [eax + 0144h]
mov edx, dword ptr [esp + 088h]
mov esi, eax
mov eax, 3
push 030502h
mov dword ptr [esi + 0Ch], edx
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 4], eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 0Ch
mov dword ptr [esp + 090h], esi
call dword ptr [eax + 0134h]
mov edx, dword ptr [esp + 02Ch]
lea ecx, [ebx + ebx*4]
mov dword ptr [esi], eax
add esp, 010h
lea ecx, [edx + ecx*4]
mov dx, word ptr [ecx]
mov word ptr [eax], dx
mov eax, dword ptr [esi]
mov dx, word ptr [ecx + 2]
mov word ptr [eax + 2], dx
mov eax, dword ptr [esi]
mov cx, word ptr [ecx + 4]
mov word ptr [eax + 4], cx
mov dword ptr [edi + 018h], 1
mov edi, dword ptr [edi + 010h]
test edi, edi
mov dword ptr [esp + 06Ch], edi
je short loc_75ad56
mov dword ptr [edi + 014h], 0
loc_75ad56:
inc dword ptr [esp + 018h]
jmp near ptr loc_75b173
loc_75ad5f:
mov edx, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 048h], edx
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 044h], 080000000h
mov dword ptr [esp + 028h], 1
loc_75ad83:
mov eax, dword ptr [esp + 028h]
mov esi, dword ptr [esp + eax*4 + 06Ch]
test esi, esi
je near ptr loc_75aede
loc_75ad93:
xor edi, edi
loc_75ad95:
lea eax, [edi + 1]
xor edx, edx
mov ecx, 3
mov dword ptr [esp + 058h], eax
div ecx
mov dword ptr [esp + 054h], edx
mov edx, dword ptr [esi + edx*4 + 4]
mov eax, dword ptr [edx + 4]
test eax, eax
je short loc_75adc2
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jne short loc_75adc2
mov ecx, 1
jmp short loc_75adc4
loc_75adc2:
xor ecx, ecx
loc_75adc4:
mov edx, dword ptr [edx + 8]
test edx, edx
je short loc_75add9
mov eax, dword ptr [edx + 018h]
test eax, eax
jne short loc_75add9
mov eax, 1
jmp short loc_75addb
loc_75add9:
xor eax, eax
loc_75addb:
add ecx, eax
test ecx, ecx
je near ptr loc_75aec6
xor eax, eax
loc_75ade7:
mov edx, dword ptr [esp + 038h]
inc eax
mov ecx, dword ptr [edx + eax*4 - 4]
mov edx, dword ptr [ecx + 018h]
mov dword ptr [ecx + 01Ch], edx
mov ecx, dword ptr [esp + 030h]
cmp eax, ecx
jb short loc_75ade7
mov eax, edi
sub eax, 0
je short loc_75ae2b
dec eax
je short loc_75ae1b
dec eax
jne short loc_75ae39
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
jmp short loc_75ae39
loc_75ae1b:
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [esi + 8]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
jmp short loc_75ae39
loc_75ae2b:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esi + 4]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
loc_75ae39:
mov eax, dword ptr [esi]
xor edx, edx
push 1
lea eax, [eax + eax*4]
lea ecx, [ebx + eax*4]
mov eax, edi
mov ebx, 3
div ebx
mov eax, dword ptr [ebp]
mov dx, word ptr [ecx + edx*2]
mov word ptr [eax], dx
mov edx, dword ptr [esp + 058h]
mov eax, dword ptr [ebp]
mov dx, word ptr [ecx + edx*2]
mov word ptr [eax + 2], dx
lea eax, [edi + 2]
xor edx, edx
div ebx
mov eax, dword ptr [ebp]
mov cx, word ptr [ecx + edx*2]
lea edx, [esp + 070h]
push edx
mov word ptr [eax + 4], cx
push esi
mov dword ptr [ebp + 4], ebx
call near ptr _TriStripMarkTriUsed
mov ebx, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 01Ch]
push 1
lea eax, [esp + 07Ch]
push ebx
push eax
push ecx
push ebp
call near ptr _TriStripFollow
mov ecx, dword ptr [esp + 068h]
mov edx, dword ptr [ebp + 4]
add esp, 020h
lea eax, [eax + ecx*1 + 1]
sub eax, ecx
mov ecx, dword ptr [esp + 044h]
add eax, eax
sub eax, edx
cmp eax, ecx
jle short loc_75aec6
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 02Ch], edi
loc_75aec6:
mov edi, dword ptr [esp + 058h]
cmp edi, 3
jb near ptr loc_75ad95
mov esi, dword ptr [esi + 010h]
test esi, esi
jne near ptr loc_75ad93
loc_75aede:
mov eax, dword ptr [esp + 028h]
inc eax
cmp eax, 4
mov dword ptr [esp + 028h], eax
jb near ptr loc_75ad83
mov eax, dword ptr [esp + 02Ch]
sub eax, 0
je short loc_75af1f
dec eax
je short loc_75af13
dec eax
jne short loc_75af31
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
jmp short loc_75af31
loc_75af13:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 8]
jmp short loc_75af29
loc_75af1f:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 4]
loc_75af29:
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
loc_75af31:
mov eax, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 02Ch]
xor edx, edx
mov edi, 3
mov eax, dword ptr [eax]
push 4
lea ecx, [eax + eax*4]
mov eax, esi
div edi
mov eax, dword ptr [ebp]
lea ecx, [ebx + ecx*4]
mov dx, word ptr [ecx + edx*2]
mov word ptr [eax], dx
lea eax, [esi + 1]
xor edx, edx
div edi
mov eax, dword ptr [ebp]
mov dx, word ptr [ecx + edx*2]
mov word ptr [eax + 2], dx
lea eax, [esi + 2]
xor edx, edx
mov esi, edi
div esi
mov eax, dword ptr [ebp]
mov cx, word ptr [ecx + edx*2]
lea edx, [esp + 070h]
mov word ptr [eax + 4], cx
mov eax, dword ptr [esp + 01Ch]
push edx
push eax
mov dword ptr [ebp + 4], edi
call near ptr _TriStripMarkTriUsed
mov edx, dword ptr [esp + 01Ch]
push 4
lea ecx, [esp + 07Ch]
push ebx
push ecx
push edx
push ebp
call near ptr _TriStripFollow
mov ecx, dword ptr [esp + 068h]
add esp, 020h
lea edx, [eax + ecx*1 + 1]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [edx + 4]
test eax, eax
je short loc_75afcb
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jne short loc_75afcb
mov ecx, 1
jmp short loc_75afcd
loc_75afcb:
xor ecx, ecx
loc_75afcd:
mov eax, dword ptr [edx + 8]
test eax, eax
je short loc_75afe2
mov esi, dword ptr [eax + 018h]
test esi, esi
jne short loc_75afe2
mov eax, 1
jmp short loc_75afe4
loc_75afe2:
xor eax, eax
loc_75afe4:
add ecx, eax
test ecx, ecx
je near ptr loc_75b0ff
mov esi, dword ptr [esp + 034h]
mov eax, dword ptr [ebp]
push 4
push ebx
mov ecx, dword ptr [esi]
mov ax, word ptr [eax + 2]
mov word ptr [ecx], ax
mov ecx, dword ptr [ebp]
mov eax, dword ptr [esi]
mov cx, word ptr [ecx]
mov word ptr [eax + 2], cx
lea eax, [esp + 074h]
push eax
push edx
push esi
mov dword ptr [esi + 4], 2
call near ptr _TriStripFollow
mov edx, dword ptr [esp + 02Ch]
add esp, 014h
add edx, eax
mov eax, dword ptr [esi + 4]
test al, 1
mov dword ptr [esp + 018h], edx
je short loc_75b046
mov ecx, dword ptr [esi]
mov dx, word ptr [ecx + eax*2 - 4]
mov word ptr [ecx + eax*2], dx
mov eax, dword ptr [esi + 4]
inc eax
mov dword ptr [esi + 4], eax
loc_75b046:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9b8c0]
push 030502h
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0144h]
mov esi, dword ptr [esp + 03Ch]
mov ebx, eax
mov eax, dword ptr [esp + 088h]
push 030502h
mov dword ptr [ebx + 0Ch], eax
mov ecx, dword ptr [ebp + 4]
mov edx, dword ptr [esi + 4]
mov dword ptr [ebx + 4], 0
mov dword ptr [esp + 08Ch], ebx
lea eax, [ecx + edx*1 - 2]
mov ecx, eax
mov dword ptr [ebx + 8], eax
mov edx, dword ptr ds:[_RwEngineInstance]
shl ecx, 2
push ecx
call dword ptr [edx + 0134h]
mov dword ptr [ebx], eax
mov eax, dword ptr [esi + 4]
add esp, 010h
cmp eax, 2
jbe short loc_75b0d8
loc_75b0b0:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
mov edx, dword ptr [ebx + 4]
mov edi, dword ptr [ebx]
mov ax, word ptr [ecx + eax*2 - 2]
mov word ptr [edi + edx*2], ax
mov edx, dword ptr [ebx + 4]
inc edx
mov dword ptr [ebx + 4], edx
mov ecx, dword ptr [esi + 4]
dec ecx
mov eax, ecx
mov dword ptr [esi + 4], ecx
cmp eax, 2
ja short loc_75b0b0
loc_75b0d8:
mov ecx, dword ptr [ebp + 4]
mov edx, dword ptr [ebx + 4]
mov eax, dword ptr [ebx]
mov esi, dword ptr [ebp]
shl ecx, 2
lea edi, [eax + edx*2]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov eax, dword ptr [ebx + 8]
mov dword ptr [ebx + 4], eax
jmp short loc_75b16f
loc_75b0ff:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9b8c0]
push 030502h
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
mov eax, dword ptr [esp + 088h]
push 030502h
mov dword ptr [esp + 08Ch], esi
mov dword ptr [esi + 0Ch], eax
mov ecx, dword ptr [ebp + 4]
mov dword ptr [esi + 8], ecx
mov edx, dword ptr [ebp + 4]
mov dword ptr [esi + 4], edx
mov eax, dword ptr [ebp + 4]
mov ecx, dword ptr ds:[_RwEngineInstance]
shl eax, 2
push eax
call dword ptr [ecx + 0134h]
mov dword ptr [esi], eax
mov ecx, dword ptr [ebp + 4]
mov esi, dword ptr [ebp]
mov edi, eax
shl ecx, 2
mov edx, ecx
add esp, 010h
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
loc_75b16f:
mov edi, dword ptr [esp + 06Ch]
loc_75b173:
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 018h]
cmp ecx, eax
jb near ptr loc_75acbf
mov esi, dword ptr [esp + 034h]
mov ebx, eax
loc_75b189:
mov ecx, dword ptr [esi]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
mov dword ptr [esi], 0
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9b8c0]
push esi
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0148h]
mov eax, dword ptr [ebp]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
mov dword ptr [ebp], 0
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9b8c0]
push ebp
mov ecx, dword ptr [edx + eax*1 + 4]
push ecx
call dword ptr [eax + 0148h]
mov eax, dword ptr [esp + 064h]
mov edi, dword ptr [esp + 080h]
add esp, 018h
test eax, eax
je short loc_75b20f
loc_75b1f5:
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [eax + 0Ch]
push eax
push edi
call dword ptr [edx + 0148h]
add esp, 8
mov eax, esi
test esi, esi
jne short loc_75b1f5
loc_75b20f:
push edi
call near ptr _RwFreeListDestroy
mov ebp, dword ptr [esp + 068h]
mov edi, dword ptr [esp + 03Ch]
xor esi, esi
add esp, 4
cmp ebx, esi
mov dword ptr [esp + 068h], esi
jbe short loc_75b24a
loc_75b22a:
mov eax, dword ptr [edi + esi*4]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push ebp
call dword ptr [ecx + 0148h]
add esp, 8
mov dword ptr [edi + esi*4], 0
inc esi
cmp esi, ebx
jb short loc_75b22a
loc_75b24a:
push ebp
call near ptr _RwFreeListDestroy
mov edx, dword ptr ds:[_RwEngineInstance]
push edi
mov dword ptr [esp + 06Ch], 0
call dword ptr [edx + 0138h]
mov eax, dword ptr [esp + 090h]
lea ecx, [esp + 088h]
push eax
push ecx
call near ptr _TriStripJoin
mov edi, dword ptr [esp + 090h]
add esp, 010h
test edi, edi
mov esi, edi
je near ptr loc_75b33a
mov ebx, dword ptr [esp + 03Ch]
loc_75b292:
mov edx, dword ptr [esi + 4]
push 030502h
lea eax, [edx + edx*1 + 0Ch]
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0134h]
mov ecx, dword ptr [esp + 02Ch]
add esp, 8
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 8], edx
mov ecx, dword ptr [esi + 4]
lea edx, [eax + 0Ch]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax], edx
mov edx, dword ptr [eax + 4]
xor ecx, ecx
test edx, edx
jbe short loc_75b2e0
loc_75b2cb:
mov edx, dword ptr [esi]
mov ebp, dword ptr [eax]
mov dx, word ptr [edx + ecx*2]
mov word ptr [ebp + ecx*2], dx
mov edx, dword ptr [eax + 4]
inc ecx
cmp ecx, edx
jb short loc_75b2cb
loc_75b2e0:
mov edx, dword ptr [esp + 020h]
mov ecx, ebx
and ecx, 0FFFFh
inc ebx
mov dword ptr [edx + ecx*4], eax
mov esi, dword ptr [esi + 0Ch]
test esi, esi
jne short loc_75b292
mov dword ptr [esp + 03Ch], ebx
loc_75b2fb:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov esi, edi
mov edi, dword ptr [edi + 0Ch]
mov eax, dword ptr [esi]
push eax
call dword ptr [ecx + 0138h]
mov dword ptr [esi], 0
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9b8c0]
push esi
mov ecx, dword ptr [edx + eax*1 + 4]
push ecx
call dword ptr [eax + 0148h]
add esp, 0Ch
test edi, edi
jne short loc_75b2fb
mov dword ptr [esp + 080h], edi
loc_75b33a:
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 054h]
add esp, 4
add ecx, 0Ch
dec eax
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 050h], eax
jne near ptr loc_75ab31
loc_75b367:
mov ecx, dword ptr ds:[unk_c9b8c0]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1 + 4]
push eax
call near ptr _RwFreeListDestroy
mov ebp, dword ptr [esp + 040h]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9b8c0]
mov esi, ebp
add esp, 4
xor ecx, ecx
xor edi, edi
and esi, 0FFFFh
mov dword ptr [eax + edx*1 + 4], ecx
mov eax, 010h
mov dword ptr [esp + 088h], esi
jbe short loc_75b3c2
mov ebx, dword ptr [esp + 020h]
loc_75b3b1:
mov edx, dword ptr [ebx + ecx*4]
mov edx, dword ptr [edx + 4]
add edi, edx
inc ecx
cmp ecx, esi
lea eax, [eax + edx*2 + 0Ch]
jb short loc_75b3b1
loc_75b3c2:
push eax
call near ptr __rpMeshHeaderCreate
mov dword ptr [eax], 1
mov word ptr [eax + 4], bp
mov ecx, dword ptr ds:[unk_c9b8c0]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 4
lea ebx, [eax + 010h]
mov cx, word ptr [ecx + edx*1]
mov dword ptr [eax + 0Ch], 0
mov word ptr [eax + 6], cx
mov dword ptr [eax + 8], edi
mov ecx, dword ptr ds:[unk_c9b8c0]
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [esp + 058h], eax
xor ebp, ebp
inc word ptr [ecx + edx*1]
lea edx, [esi + esi*2]
test esi, esi
lea eax, [ebx + edx*4]
mov dword ptr [esp + 080h], eax
jbe short loc_75b494
loc_75b41d:
mov edi, dword ptr [esp + 080h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [ebx], edi
add ebx, 0Ch
mov ecx, dword ptr [edx + ebp*4]
mov eax, dword ptr [ecx + 4]
mov dword ptr [ebx - 8], eax
mov ecx, dword ptr [edx + ebp*4]
mov eax, dword ptr [ecx + 8]
mov dword ptr [ebx - 4], eax
mov eax, dword ptr [edx + ebp*4]
mov ecx, dword ptr [eax + 4]
mov esi, dword ptr [eax]
add ecx, ecx
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [esp + 080h]
and ecx, 3
rep movsb
mov ecx, dword ptr [ebx - 8]
mov edx, dword ptr [edx + ebp*4]
push edx
lea ecx, [eax + ecx*2]
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [esp + 084h], ecx
call dword ptr [eax + 0138h]
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 08Ch]
add esp, 4
mov dword ptr [ecx + ebp*4], 0
inc ebp
cmp ebp, eax
jb short loc_75b41d
loc_75b494:
mov edx, dword ptr [esp + 05Ch]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
mov eax, dword ptr [esp + 068h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
mov eax, dword ptr [esp + 064h]
add esp, 0Ch
pop edi
pop ebp
loc_75b4cf:
pop esi
pop ebx
add esp, 06Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
