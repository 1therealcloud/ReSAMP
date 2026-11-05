.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9CreateVertexDeclaration:near
extern _RwD3D9DeleteVertexDeclaration:near
extern __RwD3DDevice:byte
extern unk_c9ab3c:byte
extern unk_c9ab40:byte
extern unk_c9ab44:byte
extern unk_c9ab48:byte
extern unk_c9ab4c:byte
extern unk_c9bf1c:byte
public __rwD3D9Im3DRenderOpen
public loc_80e1fd
public loc_80e212
public loc_80e22a
public loc_80e242
public loc_80e25a
.text segment byte public use32 'CODE'
__rwD3D9Im3DRenderOpen:
mov eax, dword ptr ds:[unk_c9bf1c]
sub esp, 028h
mov ecx, dword ptr ds:[__RwD3DDevice]
not eax
push ebx
xor ebx, ebx
shr eax, 0Fh
push esi
and eax, 2
push ebx
push offset unk_c9ab40
push eax
push 065h
mov dword ptr ds:[unk_c9ab3c], ebx
mov edx, dword ptr [ecx]
push 0208h
push 01FFFEh
push ecx
xor esi, esi
call dword ptr [edx + 06Ch]
test eax, eax
jne near ptr loc_80e1fd
push ebp
lea edx, [esp + 0Ch]
mov esi, 0FFh
push offset unk_c9ab44
push edx
mov ebp, 1
mov word ptr [esp + 014h], bx
mov word ptr [esp + 016h], bx
mov byte ptr [esp + 018h], 2
mov byte ptr [esp + 019h], bl
mov byte ptr [esp + 01Ah], bl
mov byte ptr [esp + 01Bh], bl
mov word ptr [esp + 01Ch], bx
mov word ptr [esp + 01Eh], 0Ch
mov byte ptr [esp + 020h], 2
mov byte ptr [esp + 021h], bl
mov byte ptr [esp + 022h], 3
mov byte ptr [esp + 023h], bl
mov word ptr [esp + 024h], bx
mov word ptr [esp + 026h], 018h
mov byte ptr [esp + 028h], 4
mov byte ptr [esp + 029h], bl
mov byte ptr [esp + 02Ah], 0Ah
mov byte ptr [esp + 02Bh], bl
mov word ptr [esp + 02Ch], bx
mov word ptr [esp + 02Eh], 01Ch
mov byte ptr [esp + 030h], 1
mov byte ptr [esp + 031h], bl
mov byte ptr [esp + 032h], 5
mov byte ptr [esp + 033h], bl
mov word ptr [esp + 034h], si
mov word ptr [esp + 036h], bx
mov byte ptr [esp + 038h], 011h
mov byte ptr [esp + 039h], bl
mov byte ptr [esp + 03Ah], bl
mov byte ptr [esp + 03Bh], bl
call near ptr _RwD3D9CreateVertexDeclaration
lea eax, [esp + 014h]
push offset unk_c9ab48
push eax
mov word ptr [esp + 01Ch], bx
mov word ptr [esp + 01Eh], bx
mov byte ptr [esp + 020h], 2
mov byte ptr [esp + 021h], bl
mov byte ptr [esp + 022h], bl
mov byte ptr [esp + 023h], bl
mov word ptr [esp + 024h], bx
mov word ptr [esp + 026h], 0Ch
mov byte ptr [esp + 028h], 4
mov byte ptr [esp + 029h], bl
mov byte ptr [esp + 02Ah], 0Ah
mov byte ptr [esp + 02Bh], bl
mov word ptr [esp + 02Ch], bx
mov word ptr [esp + 02Eh], 010h
mov byte ptr [esp + 030h], 1
mov byte ptr [esp + 031h], bl
mov byte ptr [esp + 032h], 5
mov byte ptr [esp + 033h], bl
mov word ptr [esp + 034h], si
mov word ptr [esp + 036h], bx
mov byte ptr [esp + 038h], 011h
mov byte ptr [esp + 039h], bl
mov byte ptr [esp + 03Ah], bl
mov byte ptr [esp + 03Bh], bl
call near ptr _RwD3D9CreateVertexDeclaration
mov word ptr [esp + 01Ch], bx
mov word ptr [esp + 01Eh], bx
mov byte ptr [esp + 020h], 2
mov byte ptr [esp + 021h], bl
mov byte ptr [esp + 022h], bl
mov byte ptr [esp + 023h], bl
mov word ptr [esp + 024h], bx
mov word ptr [esp + 026h], 0Ch
mov byte ptr [esp + 028h], 4
mov byte ptr [esp + 029h], bl
mov byte ptr [esp + 02Ah], 0Ah
mov byte ptr [esp + 02Bh], bl
mov word ptr [esp + 02Ch], si
mov word ptr [esp + 02Eh], bx
mov byte ptr [esp + 030h], 011h
mov byte ptr [esp + 031h], bl
lea ecx, [esp + 01Ch]
push offset unk_c9ab4c
push ecx
mov byte ptr [esp + 03Ah], bl
mov byte ptr [esp + 03Bh], bl
call near ptr _RwD3D9CreateVertexDeclaration
add esp, 018h
mov eax, ebp
pop ebp
pop esi
pop ebx
add esp, 028h
ret
loc_80e1fd:
mov eax, dword ptr ds:[unk_c9ab40]
cmp eax, ebx
je short loc_80e212
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov dword ptr ds:[unk_c9ab40], ebx
loc_80e212:
mov eax, dword ptr ds:[unk_c9ab4c]
cmp eax, ebx
je short loc_80e22a
push eax
call near ptr _RwD3D9DeleteVertexDeclaration
add esp, 4
mov dword ptr ds:[unk_c9ab4c], ebx
loc_80e22a:
mov eax, dword ptr ds:[unk_c9ab48]
cmp eax, ebx
je short loc_80e242
push eax
call near ptr _RwD3D9DeleteVertexDeclaration
add esp, 4
mov dword ptr ds:[unk_c9ab48], ebx
loc_80e242:
mov eax, dword ptr ds:[unk_c9ab44]
cmp eax, ebx
je short loc_80e25a
push eax
call near ptr _RwD3D9DeleteVertexDeclaration
add esp, 4
mov dword ptr ds:[unk_c9ab44], ebx
loc_80e25a:
mov eax, esi
pop esi
pop ebx
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
