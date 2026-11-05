.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpD3D9GeometryGetUsageFlags:near
extern _RwD3D9CreateVertexBuffer:near
extern _RwD3D9CreateVertexDeclaration:near
extern _RwD3D9DestroyVertexBuffer:near
extern _RwD3D9DynamicVertexBufferCreate:near
extern _RwD3D9DynamicVertexBufferDestroy:near
extern _RwD3D9GetCaps:near
extern __rpD3D9AddDynamicGeometry:near
extern __rpD3D9FindFormatV2d:near
extern __rpD3D9VertexDeclarationGetSize:near
extern __rwD3D9SkinNeedsAManagedVertexBuffer:near
extern unk_c978a8:byte
public __rpD3D9SkinAtomicCreateVertexBuffer
public loc_7c96dd
public loc_7c9704
public loc_7c9718
public loc_7c971a
public loc_7c971d
public loc_7c9771
public loc_7c977f
public loc_7c979c
public loc_7c97be
public loc_7c97c1
public loc_7c9814
public loc_7c9817
public loc_7c9843
public loc_7c984d
public loc_7c9868
public loc_7c987e
public loc_7c9881
public loc_7c98b1
public loc_7c98bc
public loc_7c98d0
public loc_7c98e0
public loc_7c98e3
public loc_7c9917
public loc_7c9933
public loc_7c9948
public loc_7c994f
public loc_7c99c8
public loc_7c9a09
public loc_7c9a1a
public loc_7c9a34
public loc_7c9a45
public loc_7c9a51
public loc_7c9a5d
public loc_7c9a68
public loc_7c9a74
public loc_7c9a79
public loc_7c9a7e
public loc_7c9a90
public loc_7c9ac2
public loc_7c9ace
public loc_7c9ad3
public loc_7c9ad8
public loc_7c9af6
public loc_7c9b6a
public loc_7c9b7a
public loc_7c9b7d
public loc_7c9bb1
public loc_7c9bbd
public loc_7c9bd0
public loc_7c9bd5
public loc_7c9c15
public loc_7c9c5a
public loc_7c9c68
public loc_7c9c6b
public loc_7c9c94
public loc_7c9ca1
public loc_7c9caa
public loc_7c9cde
public loc_7c9cfb
public loc_7c9d01
public loc_7c9d12
public loc_7c9d1d
public loc_7c9d25
public loc_7c9d3e
public loc_7c9d44
public loc_7c9d5f
public loc_7c9d6c
.text segment byte public use32 'CODE'
__rpD3D9SkinAtomicCreateVertexBuffer:
sub esp, 0ACh
push ebx
push ebp
push esi
push edi
call near ptr _RwD3D9GetCaps
mov ecx, dword ptr ds:[unk_c978a8]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 0C0h]
mov ebx, dword ptr [eax + 018h]
push ebx
mov dword ptr [esp + 0BCh], ebx
mov edx, dword ptr [ecx + ebx*1]
mov eax, dword ptr [ebx + 8]
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 020h], eax
call near ptr _RpD3D9GeometryGetUsageFlags
mov edi, dword ptr [esp + 0C8h]
mov ecx, dword ptr [ebx + 01Ch]
add esp, 4
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 020h], ecx
lea esi, [edi + 018h]
mov ebp, 2
xor eax, eax
loc_7c96dd:
mov ecx, dword ptr [esi - 8]
cmp ecx, eax
je short loc_7c971d
mov dl, byte ptr [esi + 6]
test dl, dl
mov edx, dword ptr [esi - 4]
je short loc_7c9704
mov eax, dword ptr [esi]
push edx
push ecx
mov ecx, dword ptr [edi + 03Ch]
imul ecx, eax
push ecx
push eax
call near ptr _RwD3D9DestroyVertexBuffer
add esp, 010h
jmp short loc_7c9718
loc_7c9704:
cmp edx, eax
jne short loc_7c971a
mov dl, byte ptr [esi + 7]
test dl, dl
jne short loc_7c971a
push ecx
call near ptr _RwD3D9DynamicVertexBufferDestroy
add esp, 4
loc_7c9718:
xor eax, eax
loc_7c971a:
mov dword ptr [esi - 8], eax
loc_7c971d:
mov dword ptr [esi - 4], eax
mov dword ptr [esi], eax
mov word ptr [esi + 4], ax
mov byte ptr [esi + 6], 0
mov byte ptr [esi + 7], 0
add esi, 010h
dec ebp
jne short loc_7c96dd
mov eax, dword ptr [esp + 014h]
lea ebp, [edi + 010h]
test eax, 0FFFh
jne short loc_7c977f
mov eax, dword ptr [esp + 024h]
test eax, eax
je short loc_7c9771
mov ecx, dword ptr [eax + 020h]
test ecx, ecx
jne short loc_7c9771
mov eax, dword ptr [esp + 0C8h]
test eax, eax
je short loc_7c9771
mov edx, dword ptr [esp + 0C0h]
push edi
push edx
call near ptr __rwD3D9SkinNeedsAManagedVertexBuffer
add esp, 8
test eax, eax
je short loc_7c977f
loc_7c9771:
mov edx, 1
mov dword ptr [esp + 018h], edx
mov byte ptr [ebp + 0Eh], dl
jmp short loc_7c979c
loc_7c977f:
push ebx
mov dword ptr [esp + 01Ch], 2
mov byte ptr [ebp + 0Eh], 0
mov byte ptr [ebp + 01Eh], 1
call near ptr __rpD3D9AddDynamicGeometry
mov edx, dword ptr [esp + 01Ch]
add esp, 4
loc_7c979c:
mov eax, dword ptr [esp + 024h]
test eax, eax
je near ptr loc_7c9af6
mov ecx, dword ptr [eax + 020h]
test ecx, ecx
je near ptr loc_7c9af6
test byte ptr [esp + 014h], 2
je short loc_7c97be
xor eax, eax
jmp short loc_7c97c1
loc_7c97be:
lea eax, [edx - 1]
loc_7c97c1:
mov word ptr [esp + 028h], ax
mov bl, byte ptr [esp + 01Ch]
shl eax, 4
add eax, ebp
mov esi, 1
test bl, 010h
mov cx, word ptr [eax + 8]
mov byte ptr [esp + 02Ch], 2
mov word ptr [esp + 02Ah], cx
mov ecx, 0Ch
mov byte ptr [esp + 02Dh], 0
mov byte ptr [esp + 02Eh], 0
mov byte ptr [esp + 02Fh], 0
mov dword ptr [eax + 8], ecx
mov word ptr [eax + 0Ch], 2
mov edi, 4
je short loc_7c9868
test byte ptr [esp + 014h], 4
je short loc_7c9814
xor eax, eax
jmp short loc_7c9817
loc_7c9814:
lea eax, [edx - 1]
loc_7c9817:
mov word ptr [esp + 030h], ax
shl eax, 4
add eax, ebp
mov si, word ptr [eax + 8]
mov word ptr [esp + 032h], si
mov esi, dword ptr [esp + 010h]
test byte ptr [esi + 0ECh], 080h
je short loc_7c9843
mov byte ptr [esp + 034h], 0Eh
mov esi, dword ptr [eax + 8]
add esi, edi
jmp short loc_7c984d
loc_7c9843:
mov byte ptr [esp + 034h], 2
mov esi, dword ptr [eax + 8]
add esi, ecx
loc_7c984d:
mov dword ptr [eax + 8], esi
mov byte ptr [esp + 035h], 0
mov byte ptr [esp + 036h], 3
mov byte ptr [esp + 037h], 0
or word ptr [eax + 0Ch], di
mov esi, 2
loc_7c9868:
mov eax, dword ptr [esp + 014h]
test eax, 010000h
je short loc_7c98d0
test eax, 0FF2h
je short loc_7c987e
xor eax, eax
jmp short loc_7c9881
loc_7c987e:
lea eax, [edx - 1]
loc_7c9881:
mov word ptr [esp + esi*8 + 028h], ax
shl eax, 4
mov dx, word ptr [eax + ebp*1 + 8]
lea eax, [eax + ebp*1 + 8]
mov word ptr [esp + esi*8 + 02Ah], dx
mov edx, dword ptr [esp + 010h]
test byte ptr [edx + 0ECh], 080h
je short loc_7c98b1
mov byte ptr [esp + esi*8 + 02Ch], 0Eh
mov ecx, dword ptr [eax]
add ecx, edi
mov dword ptr [eax], ecx
jmp short loc_7c98bc
loc_7c98b1:
mov byte ptr [esp + esi*8 + 02Ch], 2
mov edx, dword ptr [eax]
add edx, ecx
mov dword ptr [eax], edx
loc_7c98bc:
mov edx, dword ptr [esp + 018h]
mov byte ptr [esp + esi*8 + 02Dh], 0
mov byte ptr [esp + esi*8 + 02Eh], 6
mov byte ptr [esp + esi*8 + 02Fh], 0
inc esi
loc_7c98d0:
test bl, 8
je short loc_7c9917
test byte ptr [esp + 014h], 8
je short loc_7c98e0
xor eax, eax
jmp short loc_7c98e3
loc_7c98e0:
lea eax, [edx - 1]
loc_7c98e3:
mov word ptr [esp + esi*8 + 028h], ax
shl eax, 4
add eax, ebp
inc esi
mov cx, word ptr [eax + 8]
mov byte ptr [esp + esi*8 + 024h], 4
mov word ptr [esp + esi*8 + 022h], cx
mov byte ptr [esp + esi*8 + 025h], 0
mov byte ptr [esp + esi*8 + 026h], 0Ah
mov byte ptr [esp + esi*8 + 027h], 0
mov edx, dword ptr [eax + 8]
add edx, edi
or byte ptr [eax + 0Ch], 8
mov dword ptr [eax + 8], edx
loc_7c9917:
mov eax, dword ptr [esp + 020h]
xor ebx, ebx
test eax, eax
jbe near ptr loc_7c99c8
mov edx, dword ptr [esp + 0B8h]
add edx, 034h
mov dword ptr [esp + 01Ch], edx
loc_7c9933:
mov eax, 010h
mov ecx, ebx
shl eax, cl
mov ecx, dword ptr [esp + 014h]
db 085h,0C1h ; test ecx, eax
je short loc_7c9948
xor eax, eax
jmp short loc_7c994f
loc_7c9948:
mov edx, dword ptr [esp + 018h]
lea eax, [edx - 1]
loc_7c994f:
mov word ptr [esp + esi*8 + 028h], ax
mov ecx, dword ptr [esp + 0C4h]
shl eax, 4
mov edx, dword ptr [ecx + 03Ch]
lea edi, [eax + ebp*1]
push edx
mov ax, word ptr [edi + 8]
mov word ptr [esp + esi*8 + 02Eh], ax
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [eax]
push ecx
call near ptr __rpD3D9FindFormatV2d
mov byte ptr [esp + esi*8 + 034h], al
and eax, 0FFh
push eax
mov byte ptr [esp + esi*8 + 039h], 0
mov byte ptr [esp + esi*8 + 03Ah], 5
mov byte ptr [esp + esi*8 + 03Bh], bl
call near ptr __rpD3D9VertexDeclarationGetSize
mov ecx, dword ptr [edi + 8]
mov edx, 010h
add ecx, eax
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [edi + 8], ecx
mov ecx, ebx
shl edx, cl
mov ecx, dword ptr [esp + 028h]
add esp, 0Ch
add ecx, 4
mov dword ptr [esp + 01Ch], ecx
or word ptr [edi + 0Ch], dx
inc esi
inc ebx
cmp ebx, eax
jb near ptr loc_7c9933
loc_7c99c8:
mov eax, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 024h]
lea edx, [eax - 1]
mov eax, dword ptr [edi + 010h]
cmp eax, 1
jbe near ptr loc_7c9a90
mov ecx, edx
mov word ptr [esp + esi*8 + 028h], dx
shl ecx, 4
lea eax, [ecx + ebp*1 + 8]
mov cx, word ptr [ecx + ebp*1 + 8]
mov word ptr [esp + esi*8 + 02Ah], cx
mov ecx, dword ptr [edi + 010h]
cmp ecx, 4
jb short loc_7c9a1a
mov ecx, dword ptr [esp + 010h]
mov ecx, dword ptr [ecx + 0ECh]
loc_7c9a09:
test cl, 020h
je short loc_7c9a34
mov byte ptr [esp + esi*8 + 02Ch], 0Ch
mov ecx, dword ptr [eax]
add ecx, 8
jmp short loc_7c9a7e
loc_7c9a1a:
cmp ecx, 3
mov ecx, dword ptr [esp + 010h]
mov ecx, dword ptr [ecx + 0ECh]
jb short loc_7c9a45
test cl, cl
jns short loc_7c9a09
mov byte ptr [esp + esi*8 + 02Ch], 0Eh
jmp short loc_7c9a79
loc_7c9a34:
test cl, 8
je short loc_7c9a68
mov byte ptr [esp + esi*8 + 02Ch], 0Ah
mov ecx, dword ptr [eax]
add ecx, 8
jmp short loc_7c9a7e
loc_7c9a45:
test cl, 010h
je short loc_7c9a51
mov byte ptr [esp + esi*8 + 02Ch], 0Bh
jmp short loc_7c9a79
loc_7c9a51:
test cl, 4
je short loc_7c9a5d
mov byte ptr [esp + esi*8 + 02Ch], 9
jmp short loc_7c9a79
loc_7c9a5d:
test cl, cl
jns short loc_7c9a68
mov byte ptr [esp + esi*8 + 02Ch], 0Eh
jmp short loc_7c9a79
loc_7c9a68:
test cl, 2
je short loc_7c9a74
mov byte ptr [esp + esi*8 + 02Ch], 8
jmp short loc_7c9a79
loc_7c9a74:
mov byte ptr [esp + esi*8 + 02Ch], 4
loc_7c9a79:
mov ecx, dword ptr [eax]
add ecx, 4
loc_7c9a7e:
mov dword ptr [eax], ecx
mov byte ptr [esp + esi*8 + 02Dh], 0
mov byte ptr [esp + esi*8 + 02Eh], 1
mov byte ptr [esp + esi*8 + 02Fh], 0
inc esi
loc_7c9a90:
mov word ptr [esp + esi*8 + 028h], dx
shl edx, 4
lea eax, [edx + ebp*1 + 8]
mov dx, word ptr [edx + ebp*1 + 8]
mov word ptr [esp + esi*8 + 02Ah], dx
mov ecx, dword ptr [edi + 010h]
cmp ecx, 3
jb short loc_7c9ace
mov ecx, dword ptr [esp + 010h]
test byte ptr [ecx + 0ECh], 1
je short loc_7c9ac2
mov byte ptr [esp + esi*8 + 02Ch], 5
jmp short loc_7c9ad3
loc_7c9ac2:
mov byte ptr [esp + esi*8 + 02Ch], 7
mov ecx, dword ptr [eax]
add ecx, 8
jmp short loc_7c9ad8
loc_7c9ace:
mov byte ptr [esp + esi*8 + 02Ch], 6
loc_7c9ad3:
mov ecx, dword ptr [eax]
add ecx, 4
loc_7c9ad8:
mov edi, dword ptr [esp + 0C4h]
mov dword ptr [eax], ecx
mov byte ptr [esp + esi*8 + 02Dh], 0
mov byte ptr [esp + esi*8 + 02Eh], 2
mov byte ptr [esp + esi*8 + 02Fh], 0
inc esi
jmp near ptr loc_7c9c15
loc_7c9af6:
mov ax, word ptr [ebp + 8]
mov bl, byte ptr [esp + 01Ch]
mov word ptr [esp + 02Ah], ax
mov eax, 0Ch
test bl, 010h
mov word ptr [esp + 028h], 0
mov byte ptr [esp + 02Ch], 2
mov byte ptr [esp + 02Dh], 0
mov byte ptr [esp + 02Eh], 0
mov byte ptr [esp + 02Fh], 0
mov esi, 1
mov dword ptr [ebp + 8], eax
mov word ptr [ebp + 0Ch], 2
mov ecx, 4
je short loc_7c9b6a
add dword ptr [ebp + 8], eax
or word ptr [ebp + 0Ch], cx
mov si, ax
mov word ptr [esp + 030h], 0
mov word ptr [esp + 032h], si
mov byte ptr [esp + 034h], 2
mov byte ptr [esp + 035h], 0
mov byte ptr [esp + 036h], 3
mov byte ptr [esp + 037h], 0
mov esi, 2
loc_7c9b6a:
test bl, 8
je short loc_7c9bb1
test byte ptr [esp + 014h], 8
je short loc_7c9b7a
xor eax, eax
jmp short loc_7c9b7d
loc_7c9b7a:
lea eax, [edx - 1]
loc_7c9b7d:
mov word ptr [esp + esi*8 + 028h], ax
shl eax, 4
add eax, ebp
inc esi
mov dx, word ptr [eax + 8]
mov byte ptr [esp + esi*8 + 024h], 4
mov word ptr [esp + esi*8 + 022h], dx
mov byte ptr [esp + esi*8 + 025h], 0
mov byte ptr [esp + esi*8 + 026h], 0Ah
mov byte ptr [esp + esi*8 + 027h], 0
mov edx, dword ptr [eax + 8]
add edx, ecx
or byte ptr [eax + 0Ch], 8
mov dword ptr [eax + 8], edx
loc_7c9bb1:
mov eax, dword ptr [esp + 020h]
xor ecx, ecx
test eax, eax
jbe short loc_7c9c15
mov ebx, eax
loc_7c9bbd:
mov edx, dword ptr [esp + 014h]
mov eax, 010h
shl eax, cl
db 085h,0C2h ; test edx, eax
je short loc_7c9bd0
xor eax, eax
jmp short loc_7c9bd5
loc_7c9bd0:
mov eax, dword ptr [esp + 018h]
dec eax
loc_7c9bd5:
mov word ptr [esp + esi*8 + 028h], ax
shl eax, 4
add eax, ebp
inc esi
mov dx, word ptr [eax + 8]
mov byte ptr [esp + esi*8 + 024h], 1
mov word ptr [esp + esi*8 + 022h], dx
mov byte ptr [esp + esi*8 + 025h], 0
mov byte ptr [esp + esi*8 + 026h], 5
mov byte ptr [esp + esi*8 + 027h], cl
mov edx, dword ptr [eax + 8]
add edx, 8
mov dword ptr [eax + 8], edx
mov edx, 010h
shl edx, cl
or word ptr [eax + 0Ch], dx
inc ecx
cmp ecx, ebx
jb short loc_7c9bbd
loc_7c9c15:
lea eax, [edi + 034h]
lea ecx, [esp + 028h]
push eax
push ecx
mov word ptr [esp + esi*8 + 030h], 0FFh
mov word ptr [esp + esi*8 + 032h], 0
mov byte ptr [esp + esi*8 + 034h], 011h
mov byte ptr [esp + esi*8 + 035h], 0
mov byte ptr [esp + esi*8 + 036h], 0
mov byte ptr [esp + esi*8 + 037h], 0
call near ptr _RwD3D9CreateVertexDeclaration
mov ebx, dword ptr [esp + 020h]
add esp, 8
cmp ebx, 1
jbe short loc_7c9c6b
mov edx, ebx
shl edx, 4
lea eax, [edx + ebp*1 - 8]
loc_7c9c5a:
cmp dword ptr [eax], 0
jne short loc_7c9c68
dec ebx
sub eax, 010h
cmp ebx, 1
ja short loc_7c9c5a
loc_7c9c68:
cmp ebx, 1
loc_7c9c6b:
jne short loc_7c9ca1
mov al, byte ptr [ebp + 0Eh]
test al, al
je short loc_7c9ca1
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [edi + 03Ch]
imul eax, ecx
lea edx, [ebp + 4]
push edx
push ebp
push eax
push ecx
call near ptr _RwD3D9CreateVertexBuffer
add esp, 010h
test eax, eax
jne near ptr loc_7c9d5f
loc_7c9c94:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0ACh
ret
loc_7c9ca1:
xor ebp, ebp
test ebx, ebx
jbe short loc_7c9d25
lea esi, [edi + 018h]
loc_7c9caa:
mov ecx, dword ptr [esi]
mov eax, dword ptr [edi + 03Ch]
mov dl, byte ptr [esi + 6]
imul eax, ecx
test dl, dl
je short loc_7c9cde
mov edx, dword ptr [esp + 010h]
test byte ptr [edx + 0D4h], 1
je short loc_7c9cde
lea edx, [esi - 4]
push edx
lea edx, [esi - 8]
push edx
push eax
push ecx
call near ptr _RwD3D9CreateVertexBuffer
add esp, 010h
test eax, eax
je short loc_7c9c94
jmp short loc_7c9d1d
loc_7c9cde:
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [ecx + 020h]
test edx, edx
jne short loc_7c9d01
mov edx, dword ptr [esp + 010h]
test byte ptr [edx + 0D4h], 1
jne short loc_7c9cfb
cmp ebx, 1
jne short loc_7c9d01
loc_7c9cfb:
mov byte ptr [esi + 7], 1
jmp short loc_7c9d12
loc_7c9d01:
lea ecx, [esi - 8]
push ecx
push eax
call near ptr _RwD3D9DynamicVertexBufferCreate
add esp, 8
test eax, eax
je short loc_7c9c94
loc_7c9d12:
mov byte ptr [esi + 6], 0
mov dword ptr [esi - 4], 0
loc_7c9d1d:
inc ebp
add esi, 010h
cmp ebp, ebx
jb short loc_7c9caa
loc_7c9d25:
cmp ebx, 1
jbe short loc_7c9d5f
mov edx, dword ptr [esp + 010h]
test byte ptr [edx + 0D4h], 1
je short loc_7c9d3e
mov dword ptr [edi + 030h], 1
loc_7c9d3e:
mov ecx, dword ptr [edi + 4]
lea eax, [edi + 054h]
loc_7c9d44:
mov edx, dword ptr [eax - 010h]
mov dword ptr [eax], edx
add eax, 024h
dec ecx
jne short loc_7c9d44
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 0ACh
ret
loc_7c9d5f:
mov esi, dword ptr [edi + 4]
mov dword ptr [edi + 030h], 0
lea ecx, [edi + 054h]
loc_7c9d6c:
mov eax, dword ptr [edi + 014h]
xor edx, edx
div dword ptr [edi + 018h]
mov ebx, dword ptr [ecx - 010h]
add ecx, 024h
add eax, ebx
dec esi
mov dword ptr [ecx - 024h], eax
jne short loc_7c9d6c
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 0ACh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
