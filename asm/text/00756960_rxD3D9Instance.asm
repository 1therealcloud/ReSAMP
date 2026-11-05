.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9IndexBufferCreate:near
extern _RwEngineInstance:byte
extern _RwResourcesAllocateResEntry:near
extern _RwResourcesFreeResEntry:near
extern _SortTriangles:near
extern __RwD3D9PrimConvTable:byte
extern __rwD3D9ConvertToTriList:near
extern __rwD3D9ResourceEntryInstanceDataDestroy:near
extern _qsort:near
extern unk_c9b8c0:byte
public __rxD3D9Instance
public loc_7569c4
public loc_7569e2
public loc_756a35
public loc_756a40
public loc_756a85
public loc_756a94
public loc_756aa6
public loc_756aca
public loc_756add
public loc_756adf
public loc_756b05
public loc_756b0d
public loc_756b58
public loc_756b7a
public loc_756b89
public loc_756b97
public loc_756b9d
public loc_756bb8
public loc_756bbe
public loc_756bfc
public loc_756c0d
public loc_756c23
public loc_756c3e
public loc_756c71
public loc_756c88
public loc_756c91
public loc_756caa
public loc_756cb1
public loc_756cb7
public loc_756cc5
public loc_756ccd
public loc_756cd4
public loc_756cff
public loc_756d13
public loc_756d51
public loc_756d68
public loc_756d74
.text segment byte public use32 'CODE'
__rxD3D9Instance:
sub esp, 01Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 038h]
xor eax, eax
push esi
push edi
mov ax, word ptr [ebp + 4]
xor ebx, ebx
mov dword ptr [esp + 014h], ebx
lea eax, [eax + eax*8]
lea edi, [eax*4 + 040h]
mov eax, dword ptr [esp + 048h]
cmp eax, ebx
je short loc_7569c4
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [edi + 018h]
push 03050Dh
push ecx
call dword ptr [edx + 0134h]
mov esi, eax
mov eax, dword ptr [esp + 044h]
add esp, 8
mov dword ptr [esp + 010h], esi
mov dword ptr [eax], esi
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], offset __rwD3D9ResourceEntryInstanceDataDestroy
jmp short loc_7569e2
loc_7569c4:
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 034h]
push offset __rwD3D9ResourceEntryInstanceDataDestroy
push edi
push ecx
push edx
call near ptr _RwResourcesAllocateResEntry
add esp, 010h
mov dword ptr [esp + 010h], eax
mov esi, eax
loc_7569e2:
mov ecx, edi
lea ebx, [esi + 018h]
mov edx, ecx
xor eax, eax
mov edi, ebx
shr ecx, 2
rep stosd
mov ecx, edx
xor edx, edx
and ecx, 3
rep stosb
xor eax, eax
xor ecx, ecx
mov ax, word ptr [ebp + 6]
lea edi, [ebx + 8]
mov dword ptr [ebx], eax
mov cx, word ptr [ebp + 4]
mov dword ptr [ebx + 4], ecx
mov dword ptr [esp + 034h], edx
mov dword ptr [edi], edx
mov dword ptr [ebx + 038h], edx
mov eax, dword ptr [ebp]
mov dword ptr [esp + 028h], edi
test ah, 1
jne near ptr loc_756adf
xor ecx, ecx
mov cx, word ptr [ebp + 4]
cmp ecx, edx
je short loc_756a40
lea eax, [ebp + 014h]
loc_756a35:
mov edx, dword ptr [eax]
add eax, 0Ch
add dword ptr [ebx + 038h], edx
dec ecx
jne short loc_756a35
loc_756a40:
mov edx, dword ptr [ebx + 038h]
test edx, edx
je near ptr loc_756add
mov eax, dword ptr [ebp]
mov ecx, dword ptr ds:[unk_c9b8c0]
and eax, 0FFh
add eax, ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
cmp byte ptr [eax + ecx*1 + 8], 4
jne short loc_756aa6
mov cl, byte ptr [esp + 038h]
mov eax, 055555555h
cmp cl, 0FFh
jne short loc_756a85
mov ecx, dword ptr [esp + 030h]
xor eax, eax
mov ax, word ptr [ecx + 084h]
jmp short loc_756a94
loc_756a85:
cmp cl, 1
jne short loc_756a94
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [eax + 018h]
mov eax, dword ptr [ecx + 010h]
loc_756a94:
lea eax, [eax + eax*2]
cmp edx, eax
jbe short loc_756aa6
mov dword ptr [esp + 014h], 1
mov dword ptr [ebx + 038h], eax
loc_756aa6:
mov edx, dword ptr [ebx + 038h]
push edi
push edx
call near ptr _RwD3D9IndexBufferCreate
add esp, 8
test eax, eax
je short loc_756aca
mov eax, dword ptr [edi]
lea edx, [esp + 034h]
push 0
push edx
mov ecx, dword ptr [eax]
push 0
push 0
push eax
call dword ptr [ecx + 02Ch]
loc_756aca:
mov eax, dword ptr [esp + 014h]
xor edx, edx
test eax, eax
je short loc_756adf
mov dword ptr [ebx + 0Ch], 4
jmp short loc_756b05
loc_756add:
xor edx, edx
loc_756adf:
mov eax, dword ptr [ebp]
mov ecx, dword ptr ds:[unk_c9b8c0]
mov edi, dword ptr ds:[_RwEngineInstance]
and eax, 0FFh
add eax, ecx
xor ecx, ecx
mov cl, byte ptr [eax + edi*1 + 8]
mov eax, dword ptr [ecx*4 + __RwD3D9PrimConvTable]
mov dword ptr [ebx + 0Ch], eax
loc_756b05:
lea eax, [ebx + 014h]
mov ecx, 2
loc_756b0d:
mov dword ptr [eax - 4], edx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], edx
mov word ptr [eax + 8], dx
mov byte ptr [eax + 0Ah], 0
mov byte ptr [eax + 0Bh], 0
add eax, 010h
dec ecx
jne short loc_756b0d
lea edi, [esi + 018h]
xor eax, eax
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 03Ch], eax
mov dword ptr [edi + 034h], eax
mov ax, word ptr [ebp + 4]
lea ecx, [edi + 040h]
lea esi, [ebp + 010h]
test eax, eax
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 020h], esi
db 0Fh,084h,0AEh,01h,00h,00h ; je 0x756cff
lea ebp, [ecx + 4]
mov dword ptr [esp + 024h], eax
loc_756b58:
mov ecx, dword ptr [esp + 040h]
mov ebx, dword ptr [esi + 4]
mov eax, dword ptr [ecx]
test ah, 1
je short loc_756b7a
mov eax, dword ptr [esp + 018h]
mov dword ptr [ebp + 014h], ebx
mov dword ptr [ebp], eax
add eax, ebx
mov dword ptr [esp + 018h], eax
xor ecx, ecx
jmp short loc_756bbe
loc_756b7a:
mov edi, dword ptr [esi]
xor ecx, ecx
cmp ebx, ecx
mov dword ptr [esp + 01Ch], ebx
je short loc_756bb8
or edx, 0FFFFFFFFh
loc_756b89:
mov ax, word ptr [edi]
and eax, 0FFFFh
cmp edx, eax
jb short loc_756b97
mov edx, eax
loc_756b97:
cmp ecx, eax
ja short loc_756b9d
mov ecx, eax
loc_756b9d:
mov eax, dword ptr [esp + 01Ch]
add edi, 2
dec eax
mov dword ptr [esp + 01Ch], eax
jne short loc_756b89
sub ecx, edx
inc ecx
mov dword ptr [ebp + 014h], ecx
mov dword ptr [ebp], edx
xor ecx, ecx
jmp short loc_756bbe
loc_756bb8:
mov dword ptr [ebp + 014h], ecx
mov dword ptr [ebp], ecx
loc_756bbe:
mov edx, dword ptr [esi + 8]
mov dword ptr [ebp + 0Ch], ecx
mov dword ptr [ebp + 4], edx
mov dword ptr [ebp + 8], ecx
cmp dword ptr [esp + 034h], ecx
je near ptr loc_756c88
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ebp + 018h], eax
mov eax, dword ptr [esp + 014h]
cmp eax, ecx
je short loc_756bfc
mov ecx, dword ptr [ebp]
mov edx, dword ptr [esi]
mov eax, dword ptr [esp + 034h]
push ecx
push ebx
push edx
push eax
call near ptr __rwD3D9ConvertToTriList
add esp, 010h
mov ebx, eax
jmp short loc_756c3e
loc_756bfc:
cmp dword ptr [ebp], ecx
je short loc_756c23
mov eax, dword ptr [esi]
mov ecx, dword ptr [esp + 034h]
test ebx, ebx
je short loc_756c3e
mov edx, ebx
loc_756c0d:
mov di, word ptr [eax]
add eax, 2
sub di, word ptr [ebp]
add ecx, 2
dec edx
mov word ptr [ecx - 2], di
jne short loc_756c0d
jmp short loc_756c3e
loc_756c23:
mov esi, dword ptr [esi]
mov edi, dword ptr [esp + 034h]
lea ecx, [ebx + ebx*1]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov esi, dword ptr [esp + 020h]
loc_756c3e:
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax], ebx
lea eax, [ecx + 018h]
mov ecx, dword ptr [ecx + 024h]
cmp ecx, 4
jne short loc_756c71
mov eax, 0AAAAAAABh
push offset _SortTriangles
mul ebx
shr edx, 1
push 6
push edx
mov edx, dword ptr [esp + 040h]
push edx
call near ptr _qsort
add esp, 010h
loc_756c71:
mov eax, dword ptr [esp + 034h]
lea ecx, [eax + ebx*2]
mov eax, dword ptr [esp + 03Ch]
add eax, ebx
mov dword ptr [esp + 034h], ecx
mov dword ptr [esp + 03Ch], eax
jmp short loc_756c91
loc_756c88:
mov edx, dword ptr [esp + 038h]
mov dword ptr [ebp + 018h], ecx
mov dword ptr [edx], ecx
loc_756c91:
mov eax, dword ptr [esp + 010h]
lea edi, [eax + 018h]
mov eax, dword ptr [eax + 024h]
add eax, -2
cmp eax, 4
db 077h,02Ah ; ja 0x756ccd
db 0FFh,024h,085h,074h,06Dh,075h,00h ; jmp dword ptr [eax*4 + 0x756d74]
loc_756caa:
shr ebx, 1
mov dword ptr [ebp + 01Ch], ebx
jmp short loc_756cd4
loc_756cb1:
dec ebx
mov dword ptr [ebp + 01Ch], ebx
jmp short loc_756cd4
loc_756cb7:
mov eax, 0AAAAAAABh
mul ebx
shr edx, 1
mov dword ptr [ebp + 01Ch], edx
jmp short loc_756cd4
loc_756cc5:
add ebx, -2
mov dword ptr [ebp + 01Ch], ebx
jmp short loc_756cd4
loc_756ccd:
mov dword ptr [ebp + 01Ch], 0
loc_756cd4:
mov ebx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [ebp + 010h], 0
add ebx, 024h
add ebp, 024h
add esi, 0Ch
dec eax
mov dword ptr [esp + 038h], ebx
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 024h], eax
db 0Fh,085h,059h,0FEh,0FFh,0FFh ; jne 0x756b58
loc_756cff:
mov eax, dword ptr [esp + 034h]
test eax, eax
je short loc_756d13
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [ecx]
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 030h]
loc_756d13:
mov eax, dword ptr [esp + 044h]
test eax, eax
je short loc_756d68
mov ecx, dword ptr [esp + 030h]
push 0
push edi
push ecx
call eax
add esp, 0Ch
test eax, eax
jne short loc_756d68
mov eax, dword ptr [esp + 048h]
test eax, eax
je short loc_756d51
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
loc_756d51:
mov ecx, dword ptr [esp + 010h]
push ecx
call near ptr _RwResourcesFreeResEntry
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
loc_756d68:
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
loc_756d74:
dd offset loc_756caa
db 0B1h,06Ch,075h,00h,0B7h,06Ch,075h,00h,0C5h,06Ch,075h,00h,0C5h,06Ch,075h,00h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
