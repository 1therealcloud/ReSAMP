.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern loc_407a62:near
extern unk_96f854:byte
extern unk_96f974:byte
extern unk_96fa94:byte
extern unk_96fdf4:byte
public sub_44d520
public loc_44d53d
public loc_44d5a0
public loc_44d630
public loc_44d657
public loc_44d6bb
public loc_44d742
public loc_44d769
public loc_44d773
.text segment byte public use32 'CODE'
sub_44d520:
sub esp, 8
mov al, byte ptr [ecx + 036h]
push ebx
push ebp
shr al, 3
cmp al, 2
push esi
push edi
mov dword ptr [esp + 014h], ecx
je short loc_44d53d
cmp al, 3
jne near ptr loc_44d769
loc_44d53d:
mov edi, dword ptr [ecx + 0390h]
movzx eax, di
mov edx, dword ptr [eax*4 + unk_96f854]
test edx, edx
je near ptr loc_44d769
movzx edx, word ptr [ecx + 0394h]
mov eax, dword ptr [edx*4 + unk_96f854]
test eax, eax
je near ptr loc_44d769
mov edx, edi
shr edx, 010h
imul edx, edx, 01Ch
mov eax, edi
mov dword ptr [esp + 010h], eax
movzx eax, ax
mov eax, dword ptr [eax*4 + unk_96f854]
mov bl, byte ptr [edx + eax*1 + 018h]
xor esi, esi
test bl, 0Fh
jbe near ptr loc_44d657
movzx ebx, di
shl ebx, 2
mov ebp, dword ptr [ebx + unk_96fa94]
mov edi, edi
loc_44d5a0:
mov eax, edi
movzx edx, ax
mov edx, dword ptr [edx*4 + unk_96f854]
mov dword ptr [esp + 010h], eax
shr eax, 010h
imul eax, eax, 01Ch
movsx eax, word ptr [eax + edx*1 + 010h]
mov dx, word ptr [ecx + 0394h]
add eax, esi
cmp word ptr [ebp + eax*4], dx
lea eax, [ebp + eax*4]
jne short loc_44d630
mov dx, word ptr [eax + 2]
cmp dx, word ptr [ecx + 0396h]
jne short loc_44d630
mov edx, edi
shr edx, 010h
imul edx, edx, 01Ch
mov eax, edi
mov dword ptr [esp + 010h], eax
movzx eax, ax
mov eax, dword ptr [eax*4 + unk_96f854]
movsx edx, word ptr [edx + eax*1 + 010h]
mov eax, dword ptr [ebx + unk_96fdf4]
add edx, esi
movzx edx, word ptr [eax + edx*2]
mov eax, edx
shr eax, 0Ah
shl eax, 2
cmp dword ptr [eax + unk_96f854], 0
je short loc_44d630
mov eax, dword ptr [eax + unk_96f974]
and edx, 03FFh
imul edx, edx, 0Eh
test byte ptr [eax + edx*1 + 0Ch], 3
jne near ptr loc_44d773
loc_44d630:
mov eax, edi
movzx edx, ax
mov edx, dword ptr [edx*4 + unk_96f854]
mov dword ptr [esp + 010h], eax
shr eax, 010h
imul eax, eax, 01Ch
movzx eax, byte ptr [eax + edx*1 + 018h]
inc esi
and eax, 0Fh
cmp esi, eax
jl near ptr loc_44d5a0
loc_44d657:
mov dx, word ptr [ecx + 0398h]
cmp dx, -1
je near ptr loc_44d769
mov edi, dword ptr [ecx + 0398h]
movzx eax, di
mov esi, dword ptr [eax*4 + unk_96f854]
test esi, esi
je near ptr loc_44d769
mov ebx, edi
shr ebx, 010h
imul ebx, ebx, 01Ch
mov eax, edi
mov dword ptr [esp + 010h], eax
movzx eax, ax
mov eax, dword ptr [eax*4 + unk_96f854]
xor esi, esi
test byte ptr [ebx + eax*1 + 018h], 0Fh
jbe near ptr loc_44d769
mov cx, word ptr [ecx + 0390h]
movzx ebx, dx
shl ebx, 2
mov ebp, dword ptr [ebx + unk_96fa94]
lea esp, [esp]
loc_44d6bb:
mov eax, edi
movzx edx, ax
mov edx, dword ptr [edx*4 + unk_96f854]
mov dword ptr [esp + 010h], eax
shr eax, 010h
imul eax, eax, 01Ch
movsx eax, word ptr [eax + edx*1 + 010h]
add eax, esi
cmp word ptr [ebp + eax*4], cx
lea eax, [ebp + eax*4]
jne short loc_44d742
mov dx, word ptr [eax + 2]
mov eax, dword ptr [esp + 014h]
cmp dx, word ptr [eax + 0392h]
jne short loc_44d742
mov eax, edi
movzx edx, ax
mov edx, dword ptr [edx*4 + unk_96f854]
mov dword ptr [esp + 010h], eax
shr eax, 010h
imul eax, eax, 01Ch
movsx eax, word ptr [eax + edx*1 + 010h]
mov edx, dword ptr [ebx + unk_96fdf4]
add eax, esi
movzx edx, word ptr [edx + eax*2]
mov eax, edx
shr eax, 0Ah
shl eax, 2
cmp dword ptr [eax + unk_96f854], 0
je short loc_44d742
mov eax, dword ptr [eax + unk_96f974]
and edx, 03FFh
imul edx, edx, 0Eh
test byte ptr [eax + edx*1 + 0Ch], 3
jne short loc_44d773
loc_44d742:
mov eax, edi
movzx edx, ax
mov edx, dword ptr [edx*4 + unk_96f854]
mov dword ptr [esp + 010h], eax
shr eax, 010h
imul eax, eax, 01Ch
movzx eax, byte ptr [eax + edx*1 + 018h]
inc esi
and eax, 0Fh
cmp esi, eax
jl near ptr loc_44d6bb
loc_44d769:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 8
ret
loc_44d773:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 8
ret
jmp near ptr loc_407a62
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
