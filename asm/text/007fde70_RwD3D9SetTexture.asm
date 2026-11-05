.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9AddressConvTable:byte
extern __RwD3D9FilterModeConvTable:byte
extern __RwD3DDevice:byte
extern __rwD3D9RWSetRasterStage:near
extern unk_884954:byte
extern unk_c9893c:byte
extern unk_c98940:byte
extern unk_c9894c:byte
extern unk_c98950:byte
extern unk_c98954:byte
extern unk_c98960:byte
extern unk_c98b40:byte
extern unk_c99248:byte
extern unk_c9924c:byte
extern unk_c992a8:byte
extern unk_c992ac:byte
extern unk_c9a4e8:byte
extern unk_c9a4ec:byte
extern unk_c9a508:byte
extern unk_c9a50c:byte
extern unk_c9a510:byte
extern unk_c9a514:byte
extern unk_c9a51c:byte
extern unk_c9a5e8:byte
extern unk_c9a5ec:byte
public _RwD3D9SetTexture
public loc_7fdecf
public loc_7fdf12
public loc_7fdf54
public loc_7fdf62
public loc_7fdfd6
public loc_7fdfec
public loc_7fe03a
public loc_7fe071
public loc_7fe094
.text segment byte public use32 'CODE'
_RwD3D9SetTexture:
push ebx
mov ebx, dword ptr [esp + 8]
xor edx, edx
push esi
cmp ebx, edx
je near ptr loc_7fdfec
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 050h]
push ebp
push edi
lea edi, [esi + esi*2]
shl edi, 3
shr eax, 8
mov ecx, dword ptr [edi + unk_c9a50c]
and eax, 0Fh
cmp eax, ecx
je short loc_7fdecf
lea ecx, [esi*8]
mov dword ptr [edi + unk_c9a50c], eax
mov eax, dword ptr [eax*4 + __RwD3D9AddressConvTable]
sub ecx, esi
push eax
push 1
mov dword ptr [ecx*8 + unk_c9893c], eax
mov ecx, dword ptr ds:[__RwD3DDevice]
push esi
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 0114h]
loc_7fdecf:
mov eax, dword ptr [ebx + 050h]
mov ecx, dword ptr [edi + unk_c9a510]
shr eax, 0Ch
and eax, 0Fh
cmp eax, ecx
je short loc_7fdf12
lea ecx, [esi*8]
mov dword ptr [edi + unk_c9a510], eax
mov eax, dword ptr [eax*4 + __RwD3D9AddressConvTable]
sub ecx, esi
push eax
push 2
mov dword ptr [ecx*8 + unk_c98940], eax
mov ecx, dword ptr ds:[__RwD3DDevice]
push esi
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 0114h]
loc_7fdf12:
mov ebp, dword ptr [ebx + 050h]
mov eax, dword ptr ds:[unk_c9a5e8]
and ebp, 0FFh
test eax, eax
jle short loc_7fdf62
xor ecx, ecx
mov cl, byte ptr [eax + ebx*1]
mov eax, dword ptr [edi + unk_c9a51c]
mov ebx, ecx
cmp eax, ebx
je short loc_7fdf54
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
mov dword ptr [edi + unk_c9a51c], ebx
mov dword ptr ds:[unk_c98960], ebx
mov edx, dword ptr [eax]
push 0Ah
push 0
push eax
call dword ptr [edx + 0114h]
loc_7fdf54:
cmp ebx, 1
mov ebx, dword ptr [esp + 014h]
jle short loc_7fdf62
mov ebp, 7
loc_7fdf62:
cmp dword ptr [edi + unk_c9a514], ebp
je short loc_7fdfd6
mov ebx, dword ptr [ebp*8 + __RwD3D9FilterModeConvTable]
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr [edi + unk_c9a514], ebp
lea edi, [esi*8]
mov ebp, dword ptr [ebp*8 + unk_884954]
sub edi, esi
shl edi, 3
push ebx
push 6
mov dword ptr [edi + unk_c98950], ebx
mov ecx, dword ptr [eax]
push esi
push eax
call dword ptr [ecx + 0114h]
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
mov dword ptr [edi + unk_c9894c], ebx
push 5
mov edx, dword ptr [eax]
push esi
push eax
call dword ptr [edx + 0114h]
mov eax, dword ptr ds:[__RwD3DDevice]
push ebp
mov dword ptr [edi + unk_c98954], ebp
push 7
mov ecx, dword ptr [eax]
push esi
push eax
call dword ptr [ecx + 0114h]
mov ebx, dword ptr [esp + 014h]
loc_7fdfd6:
mov edx, dword ptr [ebx]
push esi
push edx
call near ptr __rwD3D9RWSetRasterStage
add esp, 8
mov eax, 1
pop edi
pop ebp
pop esi
pop ebx
ret
loc_7fdfec:
mov ecx, dword ptr [esp + 010h]
cmp ecx, edx
jne short loc_7fe071
cmp dword ptr ds:[unk_c9a4ec], edx
je short loc_7fe071
mov eax, dword ptr ds:[unk_c9a4e8]
mov dword ptr ds:[unk_c9a4ec], edx
cmp eax, edx
jne short loc_7fe071
mov eax, dword ptr ds:[unk_c992ac]
mov dword ptr ds:[unk_c992a8], edx
cmp eax, edx
jne short loc_7fe03a
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c992ac], 1
mov dword ptr [eax*4 + unk_c98b40], 01Bh
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe03a:
cmp dword ptr ds:[unk_c99248], edx
je short loc_7fe071
mov eax, dword ptr ds:[unk_c9924c]
mov dword ptr ds:[unk_c99248], edx
cmp eax, edx
jne short loc_7fe071
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9924c], 1
mov dword ptr [eax*4 + unk_c98b40], 0Fh
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe071:
lea eax, [ecx + ecx*2]
cmp dword ptr [eax*8 + unk_c9a508], edx
je short loc_7fe094
mov dword ptr [eax*8 + unk_c9a508], edx
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
push ecx
mov esi, dword ptr [eax]
push eax
call dword ptr [esi + 0104h]
loc_7fe094:
pop esi
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
