.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z:near
extern unk_86b818:byte
extern unk_86b918:byte
public ?emit_dqt@D3DX@@YGHPAUjpeg_compress_struct@1@H@Z
public loc_5c55fe
public loc_5c5613
public loc_5c5622
public loc_5c562c
public loc_5c5635
public loc_5c563f
public loc_5c5649
public loc_5c5653
public loc_5c565d
public loc_5c5667
public loc_5c56db
public loc_5c56e0
public loc_5c5724
public loc_5c5751
public loc_5c5768
.text segment byte public use32 'CODE'
?emit_dqt@D3DX@@YGHPAUjpeg_compress_struct@1@H@Z:
sub esp, 8
push ebx
push esi
mov esi, eax
mov eax, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esi + eax*4 + 048h]
test edi, edi
mov dword ptr [esp + 010h], edi
jne short loc_5c55fe
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 034h
mov edx, dword ptr [esi]
mov dword ptr [edx + 018h], eax
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c55fe:
mov dword ptr [esp + 0Ch], 0
lea eax, [edi + 4]
mov ebx, 8
mov edx, 0FFh
loc_5c5613:
cmp word ptr [eax - 4], dx
mov ecx, 1
jbe short loc_5c5622
mov dword ptr [esp + 0Ch], ecx
loc_5c5622:
cmp word ptr [eax - 2], dx
jbe short loc_5c562c
mov dword ptr [esp + 0Ch], ecx
loc_5c562c:
cmp word ptr [eax], dx
jbe short loc_5c5635
mov dword ptr [esp + 0Ch], ecx
loc_5c5635:
cmp word ptr [eax + 2], dx
jbe short loc_5c563f
mov dword ptr [esp + 0Ch], ecx
loc_5c563f:
cmp word ptr [eax + 4], dx
jbe short loc_5c5649
mov dword ptr [esp + 0Ch], ecx
loc_5c5649:
cmp word ptr [eax + 6], dx
jbe short loc_5c5653
mov dword ptr [esp + 0Ch], ecx
loc_5c5653:
cmp word ptr [eax + 8], dx
jbe short loc_5c565d
mov dword ptr [esp + 0Ch], ecx
loc_5c565d:
cmp word ptr [eax + 0Ah], dx
jbe short loc_5c5667
mov dword ptr [esp + 0Ch], ecx
loc_5c5667:
add eax, 010h
dec ebx
jne short loc_5c5613
mov al, byte ptr [edi + 080h]
test al, al
jne near ptr loc_5c5768
push ebp
push 0DBh
call near ptr ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
mov ebx, dword ptr [esp + 014h]
add esp, 4
neg ebx
sbb ebx, ebx
and ebx, 040h
add ebx, 043h
call near ptr ?emit_2bytes@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov eax, dword ptr [esi + 018h]
mov cl, byte ptr [esp + 010h]
mov bl, byte ptr [esp + 01Ch]
mov edx, dword ptr [eax]
shl cl, 4
add cl, bl
mov byte ptr [edx], cl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
mov ebp, 018h
jne short loc_5c56db
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c56db
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], ebp
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c56db:
mov edi, offset unk_86b818
loc_5c56e0:
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [edi]
movzx ebx, word ptr [eax + edx*2]
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_5c5724
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [eax]
mov ecx, ebx
shr ecx, 8
mov byte ptr [edx], cl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5724
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5724
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], ebp
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c5724:
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [eax]
mov byte ptr [edx], bl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5751
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5751
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], ebp
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c5751:
add edi, 4
cmp edi, offset unk_86b918
jl short loc_5c56e0
mov edx, dword ptr [esp + 014h]
mov byte ptr [edx + 080h], 1
pop ebp
loc_5c5768:
mov eax, dword ptr [esp + 0Ch]
pop edi
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
