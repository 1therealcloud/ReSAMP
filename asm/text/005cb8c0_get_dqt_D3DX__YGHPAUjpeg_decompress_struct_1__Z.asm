.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_alloc_quant_table@D3DX@@YGPAUJQUANT_TBL@1@PAUjpeg_common_struct@1@@Z:near
extern unk_86b818:byte
extern unk_86b918:byte
public ?get_dqt@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5cb8ea
public loc_5cb910
public loc_5cb926
public loc_5cb93e
public loc_5cb988
public loc_5cb9a3
public loc_5cb9b7
public loc_5cb9db
public loc_5cb9fd
public loc_5cba0c
public loc_5cba29
public loc_5cba2c
public loc_5cba62
public loc_5cbabf
public loc_5cbadb
public loc_5cbaed
public loc_5cbb00
public loc_5cbb0e
.text segment byte public use32 'CODE'
?get_dqt@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
sub esp, 018h
push ebx
push ebp
push esi
mov esi, dword ptr [edi + 018h]
mov ebp, dword ptr [esi + 4]
test ebp, ebp
mov ebx, dword ptr [esi]
mov dword ptr [esp + 010h], esi
jne short loc_5cb8ea
push edi
call dword ptr [esi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cbb0e
mov ebx, dword ptr [esi]
mov ebp, dword ptr [esi + 4]
loc_5cb8ea:
xor eax, eax
mov ah, byte ptr [ebx]
dec ebp
inc ebx
test ebp, ebp
mov dword ptr [esp + 0Ch], eax
jne short loc_5cb910
push edi
call dword ptr [esi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cbb0e
mov ebx, dword ptr [esi]
mov ebp, dword ptr [esi + 4]
mov eax, dword ptr [esp + 0Ch]
loc_5cb910:
movzx ecx, byte ptr [ebx]
add eax, ecx
dec ebp
sub eax, 2
inc ebx
test eax, eax
mov dword ptr [esp + 0Ch], eax
jle near ptr loc_5cbaed
loc_5cb926:
test ebp, ebp
jne short loc_5cb93e
push edi
call dword ptr [esi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cbb0e
mov ebx, dword ptr [esi]
mov ebp, dword ptr [esi + 4]
loc_5cb93e:
movzx esi, byte ptr [ebx]
mov edx, dword ptr [edi]
mov dword ptr [edx + 014h], 051h
mov ecx, dword ptr [edi]
mov eax, esi
sar eax, 4
and esi, 0Fh
mov dword ptr [ecx + 018h], esi
mov edx, dword ptr [edi]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [edx + 01Ch], eax
mov eax, dword ptr [edi]
push 1
dec ebp
push edi
inc ebx
call dword ptr [eax + 4]
add esp, 8
cmp esi, 4
jl short loc_5cb988
mov ecx, dword ptr [edi]
mov dword ptr [ecx + 014h], 01Fh
mov edx, dword ptr [edi]
mov dword ptr [edx + 018h], esi
mov eax, dword ptr [edi]
push edi
call dword ptr [eax]
add esp, 4
loc_5cb988:
mov eax, dword ptr [edi + esi*4 + 090h]
test eax, eax
jne short loc_5cb9a3
push edi
call near ptr ?jpeg_alloc_quant_table@D3DX@@YGPAUJQUANT_TBL@1@PAUjpeg_common_struct@1@@Z
add esp, 4
mov dword ptr [edi + esi*4 + 090h], eax
loc_5cb9a3:
mov ecx, dword ptr [edi + esi*4 + 090h]
mov esi, offset unk_86b818
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 018h], esi
loc_5cb9b7:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
je short loc_5cba0c
test ebp, ebp
mov esi, dword ptr [esp + 010h]
jne short loc_5cb9db
push edi
call dword ptr [esi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cbb0e
mov ebx, dword ptr [esi]
mov ebp, dword ptr [esi + 4]
loc_5cb9db:
xor edx, edx
mov dh, byte ptr [ebx]
dec ebp
inc ebx
test ebp, ebp
mov dword ptr [esp + 014h], edx
jne short loc_5cb9fd
push edi
call dword ptr [esi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cbb0e
mov ebx, dword ptr [esi]
mov ebp, dword ptr [esi + 4]
loc_5cb9fd:
movzx eax, byte ptr [ebx]
mov ecx, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 018h]
add ecx, eax
jmp short loc_5cba2c
loc_5cba0c:
test ebp, ebp
jne short loc_5cba29
mov ebp, dword ptr [esp + 010h]
push edi
call dword ptr [ebp + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cbb0e
mov ebx, dword ptr [ebp]
mov ebp, dword ptr [ebp + 4]
loc_5cba29:
movzx ecx, byte ptr [ebx]
loc_5cba2c:
mov edx, dword ptr [esi]
mov eax, dword ptr [esp + 020h]
dec ebp
add esi, 4
inc ebx
cmp esi, offset unk_86b918
mov dword ptr [esp + 014h], ecx
mov word ptr [eax + edx*2], cx
mov dword ptr [esp + 018h], esi
jl near ptr loc_5cb9b7
mov edx, dword ptr [edi]
cmp dword ptr [edx + 068h], 2
jl short loc_5cbabf
lea esi, [eax + 4]
mov dword ptr [esp + 018h], 8
loc_5cba62:
mov eax, dword ptr [edi]
movzx ecx, word ptr [esi - 4]
add eax, 018h
mov dword ptr [eax], ecx
movzx edx, word ptr [esi - 2]
mov dword ptr [eax + 4], edx
movzx ecx, word ptr [esi]
mov dword ptr [eax + 8], ecx
movzx edx, word ptr [esi + 2]
mov dword ptr [eax + 0Ch], edx
movzx ecx, word ptr [esi + 4]
mov dword ptr [eax + 010h], ecx
movzx edx, word ptr [esi + 6]
mov dword ptr [eax + 014h], edx
movzx ecx, word ptr [esi + 8]
mov dword ptr [eax + 018h], ecx
movzx edx, word ptr [esi + 0Ah]
mov dword ptr [eax + 01Ch], edx
mov eax, dword ptr [edi]
mov dword ptr [eax + 014h], 05Dh
mov ecx, dword ptr [edi]
push 2
push edi
call dword ptr [ecx + 4]
mov eax, dword ptr [esp + 020h]
add esp, 8
add esi, 010h
dec eax
mov dword ptr [esp + 018h], eax
jne short loc_5cba62
loc_5cbabf:
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 01Ch]
sub ecx, 041h
test eax, eax
mov dword ptr [esp + 0Ch], ecx
je short loc_5cbadb
mov eax, ecx
sub eax, 040h
mov dword ptr [esp + 0Ch], eax
loc_5cbadb:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
mov esi, dword ptr [esp + 010h]
jg near ptr loc_5cb926
test eax, eax
loc_5cbaed:
je short loc_5cbb00
mov edx, dword ptr [edi]
mov dword ptr [edx + 014h], 0Bh
mov eax, dword ptr [edi]
push edi
call dword ptr [eax]
add esp, 4
loc_5cbb00:
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], ebp
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 018h
ret
loc_5cbb0e:
pop esi
pop ebp
xor al, al
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
