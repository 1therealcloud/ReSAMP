.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _SortPolygons:near
extern __rpTriStripMeshCreate:near
extern __rpTriStripMeshCreateOutput:near
extern _qsort:near
public _RpBuildMeshGenerateTriStrip
public loc_75c3bd
public loc_75c3e5
public loc_75c3fc
public loc_75c420
public loc_75c436
public loc_75c43f
public loc_75c470
public loc_75c4aa
public loc_75c4b3
public loc_75c542
public loc_75c546
public loc_75c58d
public loc_75c5a7
public loc_75c603
public loc_75c611
public loc_75c617
public loc_75c630
.text segment byte public use32 'CODE'
_RpBuildMeshGenerateTriStrip:
sub esp, 018h
push ebx
push ebp
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 028h]
push edi
xor ebp, ebp
push 010502h
mov eax, dword ptr [esi + 4]
xor edi, edi
shl eax, 2
push eax
mov dword ptr [esp + 018h], ebp
call dword ptr [ecx + 0134h]
mov dword ptr [esp + 034h], eax
mov eax, dword ptr [esi + 4]
add esp, 8
cmp eax, edi
mov dword ptr [esp + 014h], edi
jbe short loc_75c3fc
loc_75c3bd:
mov eax, dword ptr [esi + 8]
add eax, edi
mov dx, word ptr [eax]
mov cx, word ptr [eax + 2]
cmp dx, cx
je short loc_75c3e5
mov bx, word ptr [eax + 4]
cmp cx, bx
je short loc_75c3e5
cmp bx, dx
je short loc_75c3e5
mov edx, dword ptr [esp + 02Ch]
inc ebp
mov dword ptr [edx + ebp*4 - 4], eax
loc_75c3e5:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 4]
inc eax
add edi, 014h
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jb short loc_75c3bd
mov dword ptr [esp + 010h], ebp
loc_75c3fc:
mov eax, dword ptr [esp + 02Ch]
push offset _SortPolygons
push 4
push ebp
push eax
call near ptr _qsort
mov ebx, 1
add esp, 010h
cmp ebp, ebx
mov dword ptr [esp + 020h], ebx
mov eax, ebx
jbe short loc_75c43f
loc_75c420:
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [ecx + eax*4 - 4]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [edx + 8]
mov esi, dword ptr [ecx + 8]
cmp edx, esi
je short loc_75c436
inc ebx
loc_75c436:
inc eax
cmp eax, ebp
jb short loc_75c420
mov dword ptr [esp + 020h], ebx
loc_75c43f:
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [ebx*4]
push 010502h
push eax
call dword ptr [ecx + 0134h]
mov dword ptr [esp + 020h], eax
mov esi, 1
add esp, 8
xor edi, edi
xor eax, eax
cmp ebp, esi
mov ebp, dword ptr [esp + 030h]
jbe short loc_75c4b3
loc_75c470:
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [ecx + esi*4 - 4]
mov ecx, dword ptr [ecx + esi*4]
mov edx, dword ptr [edx + 8]
cmp edx, dword ptr [ecx + 8]
je short loc_75c4aa
mov edx, dword ptr [esp + 02Ch]
mov ecx, esi
sub ecx, eax
lea eax, [edx + eax*4]
push ecx
push eax
call near ptr __rpTriStripMeshCreate
mov ecx, dword ptr [esp + 020h]
mov dword ptr [ecx + edi*4], eax
mov edx, dword ptr [ebp + 8]
push edx
push eax
call dword ptr [ebp + 4]
add esp, 010h
inc edi
mov eax, esi
loc_75c4aa:
mov ecx, dword ptr [esp + 010h]
inc esi
cmp esi, ecx
jb short loc_75c470
loc_75c4b3:
mov ecx, dword ptr [esp + 02Ch]
sub esi, eax
push esi
lea edx, [ecx + eax*4]
push edx
call near ptr __rpTriStripMeshCreate
mov ecx, dword ptr [esp + 020h]
mov dword ptr [ecx + edi*4], eax
mov edx, dword ptr [ebp + 8]
push edx
push eax
call dword ptr [ebp + 4]
mov eax, dword ptr [esp + 020h]
push 030502h
add eax, ebx
lea ecx, [eax + eax*2]
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [ecx*4 + 010h]
push edx
call dword ptr [eax + 0134h]
mov esi, eax
mov edx, dword ptr [esp + 028h]
mov ecx, 1
add esp, 018h
mov word ptr [esi + 4], bx
lea ebx, [ebx + ebx*2]
shl ebx, 2
lea edi, [esi + 010h]
mov dword ptr [esp + 024h], ebx
xor eax, eax
add ebx, edi
cmp edx, ecx
mov dword ptr [esi], 1
mov word ptr [esi + 6], ax
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esp + 01Ch], eax
jbe short loc_75c5a7
mov ecx, dword ptr [esp + 02Ch]
dec edx
mov dword ptr [esp + 010h], edx
inc edx
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 014h], edx
jmp short loc_75c546
loc_75c542:
mov ecx, dword ptr [esp + 030h]
loc_75c546:
mov edx, dword ptr [ecx]
mov ecx, dword ptr [ecx + 4]
mov edx, dword ptr [edx + 8]
cmp edx, dword ptr [ecx + 8]
je short loc_75c58d
mov ecx, dword ptr [esp + 030h]
mov dword ptr [edi], ebx
push ebp
push edi
mov edx, dword ptr [ecx]
mov ecx, dword ptr [edx + 8]
mov edx, dword ptr [esp + 020h]
mov dword ptr [edi + 8], ecx
mov eax, dword ptr [edx + eax*4]
push eax
call near ptr __rpTriStripMeshCreateOutput
mov eax, dword ptr [edi + 4]
mov edx, dword ptr [esi + 8]
add edx, eax
add esp, 0Ch
lea ebx, [ebx + eax*2]
mov eax, dword ptr [esp + 01Ch]
add edi, 0Ch
inc eax
mov dword ptr [esi + 8], edx
mov dword ptr [esp + 01Ch], eax
loc_75c58d:
mov ecx, dword ptr [esp + 030h]
add ecx, 4
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [esp + 010h]
dec ecx
mov dword ptr [esp + 010h], ecx
jne short loc_75c542
mov ecx, dword ptr [esp + 014h]
loc_75c5a7:
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [edi], ebx
push ebp
mov ebp, dword ptr [esp + 01Ch]
mov ecx, dword ptr [edx + ecx*4 - 4]
push edi
mov edx, dword ptr [ecx + 8]
mov dword ptr [edi + 8], edx
mov eax, dword ptr [ebp + eax*4]
push eax
call near ptr __rpTriStripMeshCreateOutput
mov edi, dword ptr [edi + 4]
mov eax, dword ptr [esi + 8]
add eax, edi
push 030502h
lea ebx, [ebx + edi*2]
mov dword ptr [esi + 8], eax
mov ecx, dword ptr ds:[_RwEngineInstance]
sub ebx, esi
push ebx
push esi
call dword ptr [ecx + 013Ch]
mov edx, dword ptr [esp + 03Ch]
mov edi, dword ptr [esp + 038h]
mov esi, eax
add esp, 018h
test edi, edi
lea eax, [esi + 010h]
lea ecx, [edx + eax*1]
jbe short loc_75c611
mov edx, edi
loc_75c603:
mov ebx, dword ptr [eax + 4]
mov dword ptr [eax], ecx
add eax, 0Ch
dec edx
lea ecx, [ecx + ebx*2]
jne short loc_75c603
loc_75c611:
xor ebx, ebx
test edi, edi
jbe short loc_75c630
loc_75c617:
mov eax, dword ptr [ebp + ebx*4]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
inc ebx
cmp ebx, edi
jb short loc_75c617
loc_75c630:
mov edx, dword ptr ds:[_RwEngineInstance]
push ebp
call dword ptr [edx + 0138h]
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 8
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h
.text ends
end
