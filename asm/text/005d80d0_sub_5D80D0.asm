.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9CreateVertexBuffer:near
extern _RwD3D9CreateVertexDeclaration:near
extern _RwD3D9DestroyVertexBuffer:near
extern __rpD3D9VertexDeclarationInstV2d:near
extern __rpD3D9VertexDeclarationInstV3d:near
public _sub_5D80D0
public loc_5d8142
public loc_5d81b0
public loc_5d81e4
public loc_5d8214
public loc_5d8263
public loc_5d826d
public loc_5d8280
public loc_5d8299
public loc_5d829d
public loc_5d82d3
public loc_5d82ec
public loc_5d8307
public loc_5d8326
public loc_5d8340
public loc_5d834c
public loc_5d834f
public loc_5d837b
public loc_5d8390
public loc_5d839d
public loc_5d83a0
public loc_5d83cc
public loc_5d83e0
public loc_5d83ee
public loc_5d83f1
public loc_5d841d
public loc_5d8433
public loc_5d8440
public loc_5d8443
public loc_5d846f
public loc_5d847e
.text segment byte public use32 'CODE'
_sub_5D80D0:
sub esp, 038h
mov eax, dword ptr [esp + 03Ch]
push ebx
push ebp
push esi
mov esi, dword ptr [eax + 018h]
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 05Ch]
test al, 084h
setne byte ptr [esp + 048h]
mov dword ptr [esp + 018h], ecx
mov ecx, eax
shr eax, 4
and al, 1
shr ecx, 7
mov byte ptr [esp + 0Fh], al
mov eax, dword ptr [esp + 050h]
and cl, 1
xor ebx, ebx
cmp eax, ebx
push edi
mov edi, dword ptr [esp + 050h]
mov dword ptr [esp + 018h], esi
mov byte ptr [esp + 012h], cl
jne near ptr loc_5d82d3
mov eax, dword ptr [esi + 014h]
lea esi, [edi + 010h]
mov dword ptr [edi + 03Ch], eax
mov ecx, dword ptr [esi]
cmp ecx, ebx
je short loc_5d8142
mov ebp, dword ptr [esi + 4]
mov edx, dword ptr [esi + 8]
push ebp
push ecx
mov ecx, edx
imul ecx, eax
push ecx
push edx
call near ptr _RwD3D9DestroyVertexBuffer
add esp, 010h
mov dword ptr [esi], ebx
loc_5d8142:
cmp byte ptr [esp + 04Ch], bl
lea ebp, [esi + 4]
mov ecx, 0Ch
mov dword ptr [ebp], ebx
mov byte ptr [esi + 0Eh], bl
mov byte ptr [esi + 0Fh], bl
mov word ptr [esp + 020h], bx
mov word ptr [esp + 022h], bx
mov byte ptr [esp + 024h], 2
mov byte ptr [esp + 025h], bl
mov byte ptr [esp + 026h], bl
mov byte ptr [esp + 027h], bl
mov eax, 1
mov dword ptr [esi + 8], ecx
mov word ptr [esi + 0Ch], 2
je short loc_5d81b0
mov word ptr [esp + 02Ah], cx
mov ecx, 014h
mov byte ptr [esp + 02Ch], al
mov word ptr [esp + 028h], bx
mov byte ptr [esp + 02Dh], bl
mov byte ptr [esp + 02Eh], 5
mov byte ptr [esp + 02Fh], bl
mov eax, 2
mov dword ptr [esi + 8], ecx
mov word ptr [esi + 0Ch], 012h
loc_5d81b0:
cmp byte ptr [esp + 012h], bl
je short loc_5d81e4
mov edx, dword ptr [esi + 8]
mov word ptr [esp + eax*8 + 022h], cx
add edx, 8
mov word ptr [esp + eax*8 + 020h], bx
mov byte ptr [esp + eax*8 + 024h], 1
mov byte ptr [esp + eax*8 + 025h], bl
mov byte ptr [esp + eax*8 + 026h], 5
mov byte ptr [esp + eax*8 + 027h], 1
inc eax
add ecx, 8
or byte ptr [esi + 0Ch], 020h
mov dword ptr [esi + 8], edx
loc_5d81e4:
cmp byte ptr [esp + 013h], bl
je short loc_5d8214
mov edx, dword ptr [esi + 8]
add edx, 0Ch
mov word ptr [esp + eax*8 + 020h], bx
mov word ptr [esp + eax*8 + 022h], cx
mov byte ptr [esp + eax*8 + 024h], 2
mov byte ptr [esp + eax*8 + 025h], bl
mov byte ptr [esp + eax*8 + 026h], 3
mov byte ptr [esp + eax*8 + 027h], bl
inc eax
or byte ptr [esi + 0Ch], 4
mov dword ptr [esi + 8], edx
loc_5d8214:
lea edx, [edi + 034h]
mov word ptr [esp + eax*8 + 020h], 0FFh
mov word ptr [esp + eax*8 + 022h], bx
mov byte ptr [esp + eax*8 + 024h], 011h
mov byte ptr [esp + eax*8 + 025h], bl
mov byte ptr [esp + eax*8 + 026h], bl
mov byte ptr [esp + eax*8 + 027h], bl
push edx
lea eax, [esp + 024h]
push eax
call near ptr _RwD3D9CreateVertexDeclaration
add esp, 8
test eax, eax
je short loc_5d8263
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [edi + 03Ch]
imul eax, ecx
push ebp
push esi
push eax
push ecx
mov byte ptr [esi + 0Eh], 1
call near ptr _RwD3D9CreateVertexBuffer
add esp, 010h
test eax, eax
jne short loc_5d826d
loc_5d8263:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 038h
ret
loc_5d826d:
mov eax, dword ptr [edi + 4]
cmp eax, ebx
mov dword ptr [edi + 030h], ebx
jle short loc_5d8299
lea ecx, [edi + 054h]
mov dword ptr [esp + 014h], eax
mov edi, edi
loc_5d8280:
mov eax, dword ptr [ebp]
xor edx, edx
div dword ptr [esi + 8]
mov edx, dword ptr [ecx - 010h]
add ecx, 024h
add eax, edx
mov dword ptr [ecx - 024h], eax
dec dword ptr [esp + 014h]
jne short loc_5d8280
loc_5d8299:
mov esi, dword ptr [esp + 018h]
loc_5d829d:
cmp dword ptr [esp + 054h], ebx
mov dword ptr [esp + 014h], ebx
lea ebp, [edi + 010h]
jne short loc_5d82ec
mov eax, dword ptr [ebp]
mov ecx, dword ptr [eax]
push 0800h
lea edx, [esp + 018h]
push edx
mov edx, dword ptr [ebp + 8]
imul edx, dword ptr [edi + 03Ch]
push edx
mov edx, dword ptr [ebp + 4]
push edx
push eax
mov dword ptr [esp + 068h], 0FFFh
call dword ptr [ecx + 02Ch]
jmp short loc_5d8326
loc_5d82d3:
mov eax, dword ptr [edi + 034h]
lea edx, [esp + 018h]
push edx
lea edx, [esp + 024h]
push edx
mov dword ptr [esp + 020h], ebx
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 010h]
jmp short loc_5d829d
loc_5d82ec:
movzx eax, word ptr [esi + 0Ch]
cmp eax, 0FFFh
mov dword ptr [esp + 054h], eax
je short loc_5d8307
movzx ecx, word ptr [ebp + 0Ch]
db 085h,0C8h ; test eax, ecx
je near ptr loc_5d847e
loc_5d8307:
mov eax, dword ptr [ebp]
mov edx, dword ptr [eax]
push 0800h
lea ecx, [esp + 018h]
push ecx
mov ecx, dword ptr [ebp + 8]
imul ecx, dword ptr [edi + 03Ch]
push ecx
mov ecx, dword ptr [ebp + 4]
push ecx
push eax
call dword ptr [edx + 02Ch]
loc_5d8326:
cmp dword ptr [esp + 014h], ebx
je near ptr loc_5d847e
test byte ptr [esp + 054h], 2
je short loc_5d837b
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [edx + 014h]
xor eax, eax
loc_5d8340:
cmp byte ptr [esp + eax*8 + 026h], bl
jne short loc_5d834c
cmp byte ptr [esp + eax*8 + 027h], bl
je short loc_5d834f
loc_5d834c:
inc eax
jmp short loc_5d8340
loc_5d834f:
movzx edx, word ptr [esp + eax*8 + 020h]
shl edx, 4
mov edx, dword ptr [edx + edi*1 + 018h]
push edx
mov edx, dword ptr [edi + 03Ch]
push edx
mov edx, dword ptr [esp + 01Ch]
push ecx
movzx ecx, word ptr [esp + eax*8 + 02Eh]
add ecx, edx
movzx edx, byte ptr [esp + eax*8 + 030h]
push ecx
push edx
call near ptr __rpD3D9VertexDeclarationInstV3d
add esp, 014h
loc_5d837b:
cmp byte ptr [esp + 04Ch], bl
je short loc_5d83cc
test byte ptr [esp + 054h], 010h
je short loc_5d83cc
mov ecx, dword ptr [esi + 034h]
xor eax, eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5d8390:
cmp byte ptr [esp + eax*8 + 026h], 5
jne short loc_5d839d
cmp byte ptr [esp + eax*8 + 027h], bl
je short loc_5d83a0
loc_5d839d:
inc eax
jmp short loc_5d8390
loc_5d83a0:
movzx edx, word ptr [esp + eax*8 + 020h]
shl edx, 4
mov edx, dword ptr [edx + edi*1 + 018h]
push edx
mov edx, dword ptr [edi + 03Ch]
push edx
mov edx, dword ptr [esp + 01Ch]
push ecx
movzx ecx, word ptr [esp + eax*8 + 02Eh]
add ecx, edx
movzx edx, byte ptr [esp + eax*8 + 030h]
push ecx
push edx
call near ptr __rpD3D9VertexDeclarationInstV2d
add esp, 014h
loc_5d83cc:
cmp byte ptr [esp + 012h], bl
je short loc_5d841d
test byte ptr [esp + 054h], 020h
je short loc_5d841d
mov esi, dword ptr [esi + 038h]
xor eax, eax
mov edi, edi
loc_5d83e0:
cmp byte ptr [esp + eax*8 + 026h], 5
jne short loc_5d83ee
cmp byte ptr [esp + eax*8 + 027h], 1
je short loc_5d83f1
loc_5d83ee:
inc eax
jmp short loc_5d83e0
loc_5d83f1:
movzx ecx, word ptr [esp + eax*8 + 020h]
shl ecx, 4
mov edx, dword ptr [ecx + edi*1 + 018h]
mov ecx, dword ptr [edi + 03Ch]
push edx
movzx edx, word ptr [esp + eax*8 + 026h]
movzx eax, byte ptr [esp + eax*8 + 028h]
push ecx
mov ecx, dword ptr [esp + 01Ch]
push esi
add edx, ecx
push edx
push eax
call near ptr __rpD3D9VertexDeclarationInstV2d
add esp, 014h
loc_5d841d:
cmp byte ptr [esp + 013h], bl
je short loc_5d846f
test byte ptr [esp + 054h], 4
je short loc_5d846f
mov ecx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [ecx + 018h]
xor eax, eax
loc_5d8433:
cmp byte ptr [esp + eax*8 + 026h], 3
jne short loc_5d8440
cmp byte ptr [esp + eax*8 + 027h], bl
je short loc_5d8443
loc_5d8440:
inc eax
jmp short loc_5d8433
loc_5d8443:
movzx edx, word ptr [esp + eax*8 + 020h]
mov esi, dword ptr [esp + 014h]
shl edx, 4
mov edx, dword ptr [edx + edi*1 + 018h]
push edx
mov edx, dword ptr [edi + 03Ch]
push edx
movzx edx, byte ptr [esp + eax*8 + 02Ch]
push ecx
movzx ecx, word ptr [esp + eax*8 + 02Eh]
add ecx, esi
push ecx
push edx
call near ptr __rpD3D9VertexDeclarationInstV3d
add esp, 014h
loc_5d846f:
cmp dword ptr [esp + 014h], ebx
je short loc_5d847e
mov eax, dword ptr [ebp]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 030h]
loc_5d847e:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 038h
ret
db 090h,090h,090h,090h,090h
.text ends
end
