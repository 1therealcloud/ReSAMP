.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9CreateVertexBuffer:near
extern _RwD3D9CreateVertexDeclaration:near
extern _RwD3D9DynamicVertexBufferCreate:near
extern _RwD3D9IndexBufferCreate:near
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z8_rwerroriz:near
extern __rpMaterialListGetMaterial:near
extern __rwD3D9ResourceEntryInstanceDataDestroy:near
extern unk_c9bfd4:byte
public __rpGeometryNativeRead
public loc_763bb0
public loc_763c48
public loc_763c60
public loc_763ca7
public loc_763cbb
public loc_763cce
public loc_763d2f
public loc_763d42
public loc_763d4e
public loc_763d6c
public loc_763d71
public loc_763db1
public loc_763db5
public loc_763dd2
public loc_763dea
public loc_763e02
public loc_763e08
public loc_763e15
public loc_763e22
public loc_763e38
public loc_763e4c
public loc_763e60
public loc_763e72
public loc_763e95
.text segment byte public use32 'CODE'
__rpGeometryNativeRead:
sub esp, 0CCh
lea eax, [esp + 020h]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0DCh]
push edi
push eax
push ecx
push 1
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_763e95
mov eax, dword ptr [esp + 030h]
cmp eax, 034000h
jb near ptr loc_763e72
cmp eax, 036003h
ja near ptr loc_763e72
mov edi, 4
lea edx, [esp + 038h]
push edi
push edx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, edi
jne near ptr loc_763e95
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 038h]
sub ecx, edi
cmp eax, 9
mov dword ptr [esp + 010h], ecx
jne near ptr loc_763e95
lea eax, [esp + 01Ch]
push edi
push eax
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, edi
jne near ptr loc_763e95
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr ds:[_RwEngineInstance]
add ecx, 018h
sub eax, edi
push 03050Dh
push ecx
mov dword ptr [esp + 018h], eax
call dword ptr [edx + 0134h]
mov ecx, dword ptr [esp + 0ECh]
lea ebx, [ecx + 058h]
mov dword ptr [esp + 028h], ebx
mov dword ptr [ebx], eax
mov dword ptr [eax], 0
mov eax, dword ptr [ebx]
mov dword ptr [eax + 4], 0
mov edx, dword ptr [ebx]
mov dword ptr [edx + 0Ch], ecx
mov eax, dword ptr [ebx]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [ebx]
mov dword ptr [edx + 010h], ebx
mov eax, dword ptr [ebx]
mov dword ptr [eax + 014h], offset __rwD3D9ResourceEntryInstanceDataDestroy
mov edx, dword ptr [ebx]
mov ecx, dword ptr [esp + 024h]
add edx, 018h
push ecx
push edx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 030h]
add esp, 014h
cmp eax, ecx
jne near ptr loc_763e95
mov edx, dword ptr [esp + 010h]
mov ebp, dword ptr [ebx]
sub edx, ecx
add ebp, 018h
mov dword ptr [esp + 010h], edx
mov ecx, 2
lea edi, [ebp + 8]
lea eax, [ebp + 010h]
mov dword ptr [edi], 0
loc_763bb0:
mov dword ptr [eax], 0
add eax, 010h
dec ecx
jne short loc_763bb0
lea eax, [esp + 034h]
push 4
push eax
push esi
mov dword ptr [ebp + 034h], 0
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 4
jne near ptr loc_763e95
mov esi, dword ptr [esp + 010h]
lea edx, [esp + 03Ch]
sub esi, eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [esp + 010h], esi
lea ecx, [eax*8]
lea esi, [eax*8]
mov eax, dword ptr [esp + 0E0h]
push ecx
push edx
push eax
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, esi
jne near ptr loc_763e95
mov edx, dword ptr [esp + 010h]
lea eax, [ebp + 034h]
lea ecx, [esp + 03Ch]
sub edx, esi
push eax
push ecx
mov dword ptr [esp + 018h], edx
call near ptr _RwD3D9CreateVertexDeclaration
mov eax, dword ptr [ebp + 038h]
xor esi, esi
add esp, 8
cmp eax, esi
je short loc_763c60
push edi
push eax
call near ptr _RwD3D9IndexBufferCreate
add esp, 8
test eax, eax
jne short loc_763c60
loc_763c48:
mov edx, dword ptr [ebx]
push edx
call near ptr __rwD3D9ResourceEntryInstanceDataDestroy
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0CCh
ret
loc_763c60:
mov eax, dword ptr [edi]
cmp eax, esi
je short loc_763cbb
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
je short loc_763ca7
push esi
push eax
mov eax, dword ptr [esp + 0E8h]
push eax
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [edi]
add esp, 0Ch
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 030h]
loc_763ca7:
mov eax, dword ptr [esp + 014h]
cmp eax, esi
jne short loc_763c48
mov ecx, dword ptr [esp + 010h]
sub ecx, eax
xor esi, esi
mov dword ptr [esp + 010h], ecx
loc_763cbb:
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 028h], esi
mov dword ptr [esp + 014h], 1
lea esi, [ebp + 010h]
loc_763cce:
mov eax, dword ptr [esp + 0E0h]
push 010h
push esi
push eax
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 010h
jne near ptr loc_763dd2
mov ecx, dword ptr [esp + 010h]
sub ecx, eax
mov dword ptr [esp + 010h], ecx
mov eax, dword ptr [esi]
test eax, eax
je near ptr loc_763db5
mov edi, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 0E4h]
mov eax, dword ptr [esi + 8]
inc edi
mov edx, dword ptr [ecx + 018h]
mov dword ptr [esp + 018h], edi
mov edi, dword ptr [ebp + 03Ch]
imul edi, eax
cmp edx, 1
jle short loc_763d2f
push esi
push edi
mov byte ptr [esi + 0Eh], 0
call near ptr _RwD3D9DynamicVertexBufferCreate
add esp, 8
jmp short loc_763d42
loc_763d2f:
lea edx, [esi + 4]
mov byte ptr [esi + 0Eh], 1
push edx
push esi
push edi
push eax
call near ptr _RwD3D9CreateVertexBuffer
add esp, 010h
loc_763d42:
test eax, eax
jne short loc_763d4e
mov eax, dword ptr [esp + 014h]
test eax, eax
jne short loc_763db5
loc_763d4e:
mov al, byte ptr [esi + 0Eh]
mov dword ptr [esp + 014h], 1
test al, al
mov eax, dword ptr [esi]
lea edx, [esp + 024h]
mov ecx, dword ptr [eax]
je short loc_763d6c
push 0800h
jmp short loc_763d71
loc_763d6c:
push 02800h
loc_763d71:
push edx
mov edx, dword ptr [esi + 4]
push edi
push edx
push eax
call dword ptr [ecx + 02Ch]
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 0E0h]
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
jne short loc_763db1
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
sub eax, ebx
mov dword ptr [esp + 010h], eax
loc_763db1:
mov ebx, dword ptr [esp + 020h]
loc_763db5:
mov eax, dword ptr [esp + 028h]
add esi, 010h
inc eax
cmp eax, 2
mov dword ptr [esp + 028h], eax
jb near ptr loc_763cce
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_763dea
loc_763dd2:
mov eax, dword ptr [ebx]
push eax
call near ptr __rwD3D9ResourceEntryInstanceDataDestroy
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0CCh
ret
loc_763dea:
mov ecx, dword ptr [esp + 018h]
mov eax, 1
cmp ecx, eax
jbe short loc_763e15
test byte ptr ds:[unk_c9bfd4], al
je short loc_763e02
mov dword ptr [ebp + 030h], eax
loc_763e02:
mov ecx, dword ptr [ebp + 4]
lea eax, [ebp + 054h]
loc_763e08:
mov edx, dword ptr [eax - 010h]
mov dword ptr [eax], edx
add eax, 024h
dec ecx
jne short loc_763e08
jmp short loc_763e38
loc_763e15:
mov esi, dword ptr [ebp + 4]
mov dword ptr [ebp + 030h], 0
lea ecx, [ebp + 054h]
loc_763e22:
mov eax, dword ptr [ebp + 014h]
xor edx, edx
div dword ptr [ebp + 018h]
mov edi, dword ptr [ecx - 010h]
add ecx, 024h
add eax, edi
dec esi
mov dword ptr [ecx - 024h], eax
jne short loc_763e22
loc_763e38:
mov edi, dword ptr [ebp + 4]
test edi, edi
je short loc_763e60
mov eax, dword ptr [esp + 0E4h]
lea esi, [ebp + 048h]
lea ebx, [eax + 020h]
loc_763e4c:
mov ecx, dword ptr [esi]
push ecx
push ebx
call near ptr __rpMaterialListGetMaterial
mov dword ptr [esi], eax
add esp, 8
add esi, 024h
dec edi
jne short loc_763e4c
loc_763e60:
mov eax, dword ptr [esp + 0E4h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0CCh
ret
loc_763e72:
push 080000004h
mov dword ptr [esp + 02Ch], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 02Ch]
mov dword ptr [esp + 030h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_763e95:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0CCh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
