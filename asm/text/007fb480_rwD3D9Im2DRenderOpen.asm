.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9CreateVertexDeclaration:near
extern _RwD3D9DeleteVertexDeclaration:near
extern __RwD3DDevice:byte
extern unk_c980e0:byte
extern unk_c980e4:byte
extern unk_c980e8:byte
extern unk_c980ec:byte
extern unk_c980f0:byte
extern unk_c980f4:byte
extern unk_c9bf1c:byte
public __rwD3D9Im2DRenderOpen
public loc_7fb4de
public loc_7fb596
public loc_7fb59e
public loc_7fb5b6
public loc_7fb5d3
.text segment byte public use32 'CODE'
__rwD3D9Im2DRenderOpen:
mov eax, dword ptr ds:[unk_c9bf1c]
sub esp, 020h
push ebx
push esi
xor ebx, ebx
xor esi, esi
test eax, 010000h
mov dword ptr ds:[unk_c980e0], ebx
jne short loc_7fb4de
mov eax, dword ptr ds:[__RwD3DDevice]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 010h]
cmp eax, 0800000h
jbe short loc_7fb4de
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push offset unk_c980e8
push ebx
mov edx, dword ptr [eax]
push ebx
push 0228h
push 040000h
push eax
call dword ptr [edx + 068h]
test eax, eax
jne short loc_7fb4de
mov dword ptr ds:[unk_c980e0], 1
mov dword ptr ds:[unk_c980e4], ebx
loc_7fb4de:
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push offset unk_c980f0
push ebx
push 065h
mov dword ptr ds:[unk_c980ec], ebx
mov ecx, dword ptr [eax]
push 0228h
push 04E20h
push eax
call dword ptr [ecx + 06Ch]
test eax, eax
jne near ptr loc_7fb59e
lea edx, [esp + 8]
push offset unk_c980f4
push edx
mov esi, 1
mov word ptr [esp + 010h], bx
mov word ptr [esp + 012h], bx
mov byte ptr [esp + 014h], 3
mov byte ptr [esp + 015h], bl
mov byte ptr [esp + 016h], 9
mov byte ptr [esp + 017h], bl
mov word ptr [esp + 018h], bx
mov word ptr [esp + 01Ah], 010h
mov byte ptr [esp + 01Ch], 4
mov byte ptr [esp + 01Dh], bl
mov byte ptr [esp + 01Eh], 0Ah
mov byte ptr [esp + 01Fh], bl
mov word ptr [esp + 020h], bx
mov word ptr [esp + 022h], 014h
mov byte ptr [esp + 024h], 1
mov byte ptr [esp + 025h], bl
mov byte ptr [esp + 026h], 5
mov byte ptr [esp + 027h], bl
mov word ptr [esp + 028h], 0FFh
mov word ptr [esp + 02Ah], bx
mov byte ptr [esp + 02Ch], 011h
mov byte ptr [esp + 02Dh], bl
mov byte ptr [esp + 02Eh], bl
mov byte ptr [esp + 02Fh], bl
call near ptr _RwD3D9CreateVertexDeclaration
add esp, 8
loc_7fb596:
mov eax, esi
pop esi
pop ebx
add esp, 020h
ret
loc_7fb59e:
mov eax, dword ptr ds:[unk_c980f4]
cmp eax, ebx
je short loc_7fb5b6
push eax
call near ptr _RwD3D9DeleteVertexDeclaration
add esp, 4
mov dword ptr ds:[unk_c980f4], ebx
loc_7fb5b6:
cmp dword ptr ds:[unk_c980e0], ebx
je short loc_7fb5d3
mov eax, dword ptr ds:[unk_c980e8]
cmp eax, ebx
je short loc_7fb5d3
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
mov dword ptr ds:[unk_c980e8], ebx
loc_7fb5d3:
mov eax, dword ptr ds:[unk_c980f0]
cmp eax, ebx
je short loc_7fb596
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, esi
mov dword ptr ds:[unk_c980f0], ebx
pop esi
pop ebx
add esp, 020h
ret
.text ends
end
