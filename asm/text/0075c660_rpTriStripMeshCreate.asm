.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public __rpTriStripMeshCreate
public loc_75c673
public loc_75c67f
public loc_75c68a
public loc_75c695
public loc_75c6bb
public loc_75c6c6
public loc_75c762
public loc_75c766
public loc_75c7db
public loc_75c80f
public loc_75c834
public loc_75c875
public loc_75c889
public loc_75c898
public loc_75c89c
public loc_75c8c7
public loc_75c8d9
public loc_75c93b
public loc_75c981
public loc_75c9ab
.text segment byte public use32 'CODE'
__rpTriStripMeshCreate:
sub esp, 048h
push ebx
push ebp
mov ebp, dword ptr [esp + 058h]
push esi
push edi
xor esi, esi
xor edi, edi
test ebp, ebp
jbe short loc_75c695
loc_75c673:
mov eax, dword ptr [esp + 05Ch]
mov edx, 3
mov ecx, dword ptr [eax + edi*4]
loc_75c67f:
xor eax, eax
mov ax, word ptr [ecx]
cmp eax, esi
jbe short loc_75c68a
mov esi, eax
loc_75c68a:
add ecx, 2
dec edx
jne short loc_75c67f
inc edi
cmp edi, ebp
jb short loc_75c673
loc_75c695:
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esi + esi*2]
shl ecx, 2
push 010502h
push ecx
call dword ptr [edx + 0134h]
add esp, 8
mov dword ptr [esp + 044h], eax
test esi, esi
jbe short loc_75c6c6
add eax, 4
loc_75c6bb:
mov dword ptr [eax], eax
mov dword ptr [eax + 4], eax
add eax, 0Ch
dec esi
jne short loc_75c6bb
loc_75c6c6:
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [ebp + ebp*8]
shl eax, 2
push 010502h
push eax
call dword ptr [ecx + 0134h]
lea edx, [ebp + ebp*8]
mov esi, eax
push 030502h
mov dword ptr [esp + 060h], esi
lea eax, [ebp + edx*4]
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [esp + 024h], esi
lea ecx, [eax*4 + 02Ch]
push ecx
call dword ptr [edx + 0134h]
mov edi, eax
add esp, 010h
mov dword ptr [esp + 02Ch], edi
lea eax, [edi + 4]
lea ebx, [edi + 02Ch]
mov dword ptr [edi + 8], eax
mov dword ptr [edi], ebp
mov dword ptr [eax], eax
lea eax, [edi + 014h]
mov dword ptr [edi + 018h], eax
mov dword ptr [esp + 020h], ebx
mov dword ptr [eax], eax
lea eax, [edi + 0Ch]
mov dword ptr [edi + 010h], eax
mov dword ptr [eax], eax
lea eax, [edi + 024h]
mov dword ptr [edi + 028h], eax
mov dword ptr [eax], eax
lea eax, [edi + 01Ch]
mov dword ptr [edi + 020h], eax
mov dword ptr [eax], eax
lea eax, [ebp + ebp*2]
lea ecx, [ebp + eax*4]
xor eax, eax
test ebp, ebp
lea ecx, [ebx + ecx*4]
mov dword ptr [esp + 038h], eax
jbe near ptr loc_75c981
lea ebp, [ebx + 8]
jmp short loc_75c766
loc_75c762:
mov eax, dword ptr [esp + 038h]
loc_75c766:
mov esi, dword ptr [esp + 05Ch]
lea edx, [ebp + 020h]
mov dword ptr [esp + 034h], edx
mov esi, dword ptr [esi + eax*4]
mov si, word ptr [esi]
mov word ptr [edx], si
mov esi, dword ptr [esp + 05Ch]
mov esi, dword ptr [esi + eax*4]
mov si, word ptr [esi + 2]
mov word ptr [ebp + 022h], si
mov esi, dword ptr [esp + 05Ch]
mov eax, dword ptr [esi + eax*4]
mov ax, word ptr [eax + 4]
mov word ptr [ebp + 024h], ax
mov esi, dword ptr [edi + 0Ch]
lea eax, [edi + 0Ch]
mov dword ptr [ebp], esi
mov dword ptr [ebp + 4], eax
mov esi, dword ptr [eax]
mov dword ptr [esi + 4], ebp
mov esi, dword ptr [edi + 4]
mov dword ptr [eax], ebp
lea eax, [edi + 4]
mov dword ptr [ebx], esi
mov dword ptr [ebp - 4], eax
mov esi, dword ptr [eax]
mov dword ptr [esi + 4], ebx
mov esi, dword ptr [esp + 018h]
mov dword ptr [eax], ebx
xor eax, eax
add esi, 4
mov dword ptr [ebp + 010h], 3
mov dword ptr [esp + 040h], esi
lea esi, [ebp + 014h]
mov dword ptr [ebp + 028h], eax
mov dword ptr [esp + 01Ch], esi
loc_75c7db:
mov edx, dword ptr [esp + 034h]
inc eax
mov esi, 3
mov dword ptr [esp + 050h], eax
mov dx, word ptr [edx]
mov word ptr [esp + 014h], dx
xor edx, edx
div esi
mov eax, dword ptr [esp + 014h]
mov dx, word ptr [ebx + edx*2 + 028h]
cmp ax, dx
mov dword ptr [esp + 030h], edx
jbe short loc_75c80f
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 030h], eax
loc_75c80f:
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 044h]
and eax, 0FFFFh
lea eax, [eax + eax*2]
lea eax, [edx + eax*4]
lea edx, [eax + 4]
mov eax, dword ptr [eax + 4]
cmp eax, edx
mov dword ptr [esp + 010h], eax
je near ptr loc_75c8d9
loc_75c834:
mov eax, dword ptr [esp + 010h]
mov si, word ptr [esp + 030h]
mov eax, dword ptr [eax - 4]
mov dword ptr [esp + 04Ch], eax
cmp si, word ptr [eax + 01Ah]
jne short loc_75c8c7
mov esi, dword ptr [eax + 014h]
test esi, esi
jne short loc_75c8c7
mov esi, dword ptr [eax + 010h]
mov eax, dword ptr [ebp + 010h]
test eax, eax
mov dword ptr [esp + 048h], esi
mov dword ptr [esp + 028h], 0
jbe short loc_75c8c7
mov edi, dword ptr [esi + 018h]
lea esi, [ebp + 020h]
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 03Ch], eax
loc_75c875:
xor esi, esi
test edi, edi
jbe short loc_75c89c
mov eax, dword ptr [esp + 024h]
mov bx, word ptr [eax]
mov eax, dword ptr [esp + 048h]
add eax, 028h
loc_75c889:
cmp bx, word ptr [eax]
je short loc_75c898
inc esi
add eax, 2
cmp esi, edi
jb short loc_75c889
jmp short loc_75c89c
loc_75c898:
inc dword ptr [esp + 028h]
loc_75c89c:
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 03Ch]
add esi, 2
dec eax
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 03Ch], eax
jne short loc_75c875
mov eax, dword ptr [esp + 028h]
mov ebx, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 02Ch]
cmp eax, 2
je near ptr loc_75c9ab
loc_75c8c7:
mov eax, dword ptr [esp + 010h]
mov eax, dword ptr [eax]
cmp eax, edx
mov dword ptr [esp + 010h], eax
jne near ptr loc_75c834
loc_75c8d9:
mov esi, dword ptr [edi + 01Ch]
lea eax, [edi + 01Ch]
mov dword ptr [ecx], esi
mov dword ptr [ecx + 4], eax
mov esi, dword ptr [eax]
mov dword ptr [esi + 4], ecx
mov si, word ptr [esp + 014h]
mov dword ptr [eax], ecx
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [eax], ecx
xor eax, eax
mov dword ptr [ecx + 014h], eax
mov word ptr [ecx + 018h], si
mov si, word ptr [esp + 030h]
mov dword ptr [ecx + 01Ch], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [ecx + 010h], ebx
mov word ptr [ecx + 01Ah], si
mov dword ptr [eax], ecx
mov eax, dword ptr [esp + 040h]
mov esi, dword ptr [edx]
mov dword ptr [eax], esi
mov dword ptr [eax + 4], edx
mov esi, dword ptr [edx]
mov dword ptr [esi + 4], eax
mov esi, dword ptr [esp + 018h]
mov dword ptr [edx], eax
add esi, 0Ch
add eax, 0Ch
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 040h], eax
add ecx, 020h
loc_75c93b:
mov edx, dword ptr [esp + 034h]
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 050h]
add edx, 2
add esi, 4
cmp eax, 3
mov dword ptr [esp + 034h], edx
mov dword ptr [esp + 01Ch], esi
jb near ptr loc_75c7db
mov eax, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 060h]
add ebx, 034h
add ebp, 034h
inc eax
mov dword ptr [esp + 020h], ebx
cmp eax, edx
mov dword ptr [esp + 038h], eax
jb near ptr loc_75c762
mov esi, dword ptr [esp + 054h]
loc_75c981:
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [ecx + 0138h]
mov edx, dword ptr [esp + 048h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
add esp, 8
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 048h
ret
loc_75c9ab:
cmp dword ptr [esp + 010h], edx
je near ptr loc_75c8d9
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [edx], eax
mov dword ptr [eax + 014h], ebx
jmp near ptr loc_75c93b
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
