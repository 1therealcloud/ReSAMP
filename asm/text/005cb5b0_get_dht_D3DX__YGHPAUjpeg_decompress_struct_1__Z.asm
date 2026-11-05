.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_alloc_huff_table@D3DX@@YGPAUJHUFF_TBL@1@PAUjpeg_common_struct@1@@Z:near
public ?get_dht@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5cb5eb
public loc_5cb617
public loc_5cb630
public loc_5cb64e
public loc_5cb685
public loc_5cb6a7
public loc_5cb792
public loc_5cb7a5
public loc_5cb7b0
public loc_5cb7d6
public loc_5cb7e7
public loc_5cb805
public loc_5cb80c
public loc_5cb815
public loc_5cb82e
public loc_5cb83e
public loc_5cb887
public loc_5cb89e
public loc_5cb8b0
.text segment byte public use32 'CODE'
?get_dht@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
sub esp, 0128h
push ebx
push ebp
mov ebp, dword ptr [esp + 0134h]
push esi
push edi
mov edi, dword ptr [ebp + 018h]
mov esi, dword ptr [edi + 4]
test esi, esi
mov ebx, dword ptr [edi]
mov dword ptr [esp + 030h], edi
jne short loc_5cb5eb
push ebp
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb8b0
mov eax, dword ptr [edi + 4]
mov ebx, dword ptr [edi]
mov dword ptr [esp + 010h], eax
mov esi, eax
loc_5cb5eb:
xor eax, eax
mov ah, byte ptr [ebx]
dec esi
inc ebx
test esi, esi
mov dword ptr [esp + 014h], eax
jne short loc_5cb617
push ebp
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb8b0
mov ecx, dword ptr [edi + 4]
mov ebx, dword ptr [edi]
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 010h], ecx
mov esi, ecx
loc_5cb617:
movzx edx, byte ptr [ebx]
add eax, edx
dec esi
sub eax, 2
inc ebx
cmp eax, 010h
mov dword ptr [esp + 014h], eax
jle near ptr loc_5cb887
mov edi, edi
loc_5cb630:
test esi, esi
jne short loc_5cb64e
push ebp
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb8b0
mov eax, dword ptr [edi + 4]
mov ebx, dword ptr [edi]
mov dword ptr [esp + 010h], eax
mov esi, eax
loc_5cb64e:
movzx eax, byte ptr [ebx]
mov ecx, dword ptr [ebp]
mov dword ptr [ecx + 014h], 050h
mov edx, dword ptr [ebp]
mov dword ptr [esp + 034h], eax
mov dword ptr [edx + 018h], eax
mov eax, dword ptr [ebp]
push 1
dec esi
push ebp
inc ebx
call dword ptr [eax + 4]
add esp, 8
mov byte ptr [esp + 01Ch], 0
mov dword ptr [esp + 018h], 0
mov edi, 1
loc_5cb685:
test esi, esi
jne short loc_5cb6a7
mov esi, dword ptr [esp + 030h]
push ebp
call dword ptr [esi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb8b0
mov ecx, dword ptr [esi + 4]
mov ebx, dword ptr [esi]
mov dword ptr [esp + 010h], ecx
mov esi, ecx
loc_5cb6a7:
mov dl, byte ptr [ebx]
mov byte ptr [esp + edi*1 + 01Ch], dl
movzx eax, dl
mov edx, dword ptr [esp + 018h]
dec esi
add edx, eax
inc ebx
inc edi
cmp edi, 010h
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 018h], edx
jle short loc_5cb685
mov eax, dword ptr [ebp]
mov edx, dword ptr [esp + 014h]
movzx ecx, byte ptr [esp + 01Dh]
sub edx, 011h
add eax, 018h
mov dword ptr [esp + 014h], edx
movzx edx, byte ptr [esp + 01Eh]
mov dword ptr [eax], ecx
movzx ecx, byte ptr [esp + 01Fh]
mov dword ptr [eax + 4], edx
movzx edx, byte ptr [esp + 020h]
mov dword ptr [eax + 8], ecx
movzx ecx, byte ptr [esp + 021h]
mov dword ptr [eax + 0Ch], edx
movzx edx, byte ptr [esp + 022h]
mov dword ptr [eax + 010h], ecx
movzx ecx, byte ptr [esp + 023h]
mov dword ptr [eax + 014h], edx
movzx edx, byte ptr [esp + 024h]
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], edx
mov eax, dword ptr [ebp]
mov edi, 056h
mov dword ptr [eax + 014h], edi
mov ecx, dword ptr [ebp]
push 2
push ebp
call dword ptr [ecx + 4]
mov eax, dword ptr [ebp]
movzx edx, byte ptr [esp + 02Dh]
movzx ecx, byte ptr [esp + 02Eh]
add eax, 018h
mov dword ptr [eax], edx
movzx edx, byte ptr [esp + 02Fh]
mov dword ptr [eax + 4], ecx
movzx ecx, byte ptr [esp + 030h]
mov dword ptr [eax + 8], edx
movzx edx, byte ptr [esp + 031h]
mov dword ptr [eax + 0Ch], ecx
movzx ecx, byte ptr [esp + 032h]
mov dword ptr [eax + 010h], edx
movzx edx, byte ptr [esp + 033h]
mov dword ptr [eax + 014h], ecx
movzx ecx, byte ptr [esp + 034h]
mov dword ptr [eax + 018h], edx
mov dword ptr [eax + 01Ch], ecx
mov edx, dword ptr [ebp]
mov dword ptr [edx + 014h], edi
mov eax, dword ptr [ebp]
push 2
push ebp
call dword ptr [eax + 4]
mov eax, dword ptr [esp + 028h]
add esp, 010h
cmp eax, 0100h
jg short loc_5cb792
cmp eax, dword ptr [esp + 014h]
jle short loc_5cb7a5
loc_5cb792:
mov ecx, dword ptr [ebp]
mov dword ptr [ecx + 014h], 8
mov edx, dword ptr [ebp]
push ebp
call dword ptr [edx]
add esp, 4
loc_5cb7a5:
mov eax, dword ptr [esp + 018h]
xor edi, edi
test eax, eax
jle short loc_5cb7e7
nop
loc_5cb7b0:
test esi, esi
jne short loc_5cb7d6
mov esi, dword ptr [esp + 030h]
push ebp
call dword ptr [esi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb8b0
mov eax, dword ptr [esi + 4]
mov ebx, dword ptr [esi]
mov dword ptr [esp + 010h], eax
mov esi, eax
mov eax, dword ptr [esp + 018h]
loc_5cb7d6:
mov cl, byte ptr [ebx]
dec esi
inc ebx
mov byte ptr [esp + edi*1 + 038h], cl
inc edi
cmp edi, eax
mov dword ptr [esp + 010h], esi
jl short loc_5cb7b0
loc_5cb7e7:
mov edx, dword ptr [esp + 014h]
sub edx, eax
mov eax, dword ptr [esp + 034h]
test al, 010h
mov dword ptr [esp + 014h], edx
je short loc_5cb805
sub eax, 010h
lea esi, [ebp + eax*4 + 0B0h]
jmp short loc_5cb80c
loc_5cb805:
lea esi, [ebp + eax*4 + 0A0h]
loc_5cb80c:
test eax, eax
jl short loc_5cb815
cmp eax, 4
jl short loc_5cb82e
loc_5cb815:
mov edx, dword ptr [ebp]
mov dword ptr [edx + 014h], 01Eh
mov ecx, dword ptr [ebp]
mov dword ptr [ecx + 018h], eax
mov edx, dword ptr [ebp]
push ebp
call dword ptr [edx]
add esp, 4
loc_5cb82e:
cmp dword ptr [esi], 0
jne short loc_5cb83e
push ebp
call near ptr ?jpeg_alloc_huff_table@D3DX@@YGPAUJHUFF_TBL@1@PAUjpeg_common_struct@1@@Z
add esp, 4
mov dword ptr [esi], eax
loc_5cb83e:
mov eax, dword ptr [esi]
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax + 8], ecx
mov cl, byte ptr [esp + 02Ch]
mov dword ptr [eax + 0Ch], edx
mov byte ptr [eax + 010h], cl
mov edi, dword ptr [esi]
mov eax, dword ptr [esp + 014h]
add edi, 011h
cmp eax, 010h
mov ecx, 040h
lea esi, [esp + 038h]
rep movsd
mov edi, dword ptr [esp + 030h]
mov esi, dword ptr [esp + 010h]
jg near ptr loc_5cb630
loc_5cb887:
test eax, eax
je short loc_5cb89e
mov edx, dword ptr [ebp]
mov dword ptr [edx + 014h], 0Bh
mov eax, dword ptr [ebp]
push ebp
call dword ptr [eax]
add esp, 4
loc_5cb89e:
mov dword ptr [edi], ebx
mov dword ptr [edi + 4], esi
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 0128h
ret
loc_5cb8b0:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 0128h
ret
db 090h,090h,090h
.text ends
end
