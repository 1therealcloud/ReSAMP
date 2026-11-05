.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?get_sos@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5cb2f0
public loc_5cb30e
public loc_5cb336
public loc_5cb363
public loc_5cb39f
public loc_5cb3b4
public loc_5cb3d4
public loc_5cb3f2
public loc_5cb419
public loc_5cb431
public loc_5cb444
public loc_5cb45e
public loc_5cb4c8
public loc_5cb4e2
public loc_5cb507
public loc_5cb521
public loc_5cb52a
public loc_5cb535
.text segment byte public use32 'CODE'
?get_sos@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
sub esp, 018h
mov eax, dword ptr [esi + 0194h]
mov cl, byte ptr [eax + 0Dh]
test cl, cl
push ebx
push ebp
push edi
mov edi, dword ptr [esi + 018h]
mov ebx, dword ptr [edi]
mov ebp, dword ptr [edi + 4]
mov dword ptr [esp + 020h], edi
jne short loc_5cb2f0
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 03Eh
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5cb2f0:
test ebp, ebp
jne short loc_5cb30e
push esi
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb521
mov eax, dword ptr [edi + 4]
mov ebx, dword ptr [edi]
mov dword ptr [esp + 0Ch], eax
mov ebp, eax
loc_5cb30e:
xor ecx, ecx
mov ch, byte ptr [ebx]
dec ebp
inc ebx
test ebp, ebp
mov dword ptr [esp + 010h], ecx
jne short loc_5cb336
push esi
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb521
mov edx, dword ptr [edi + 4]
mov ebx, dword ptr [edi]
mov dword ptr [esp + 0Ch], edx
mov ebp, edx
loc_5cb336:
movzx eax, byte ptr [ebx]
mov edx, dword ptr [esp + 010h]
add edx, eax
dec ebp
inc ebx
test ebp, ebp
mov dword ptr [esp + 010h], edx
jne short loc_5cb363
push esi
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb521
mov ecx, dword ptr [edi + 4]
mov ebx, dword ptr [edi]
mov dword ptr [esp + 0Ch], ecx
mov ebp, ecx
loc_5cb363:
movzx eax, byte ptr [ebx]
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 067h
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 018h], eax
mov edx, dword ptr [esi]
push 1
dec ebp
push esi
mov dword ptr [esp + 020h], eax
inc ebx
call dword ptr [edx + 4]
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 018h]
lea ecx, [eax + eax*1 + 6]
add esp, 8
cmp edx, ecx
jne short loc_5cb39f
cmp eax, 1
jl short loc_5cb39f
cmp eax, 4
jle short loc_5cb3b4
loc_5cb39f:
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 0Bh
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
mov eax, dword ptr [esp + 01Ch]
add esp, 4
loc_5cb3b4:
test eax, eax
mov dword ptr [esi + 0124h], eax
mov dword ptr [esp + 01Ch], 0
jle near ptr loc_5cb4c8
lea ecx, [esi + 0128h]
mov dword ptr [esp + 014h], ecx
loc_5cb3d4:
test ebp, ebp
jne short loc_5cb3f2
push esi
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb521
mov edx, dword ptr [edi + 4]
mov ebx, dword ptr [edi]
mov dword ptr [esp + 0Ch], edx
mov ebp, edx
loc_5cb3f2:
movzx eax, byte ptr [ebx]
dec ebp
inc ebx
test ebp, ebp
mov dword ptr [esp + 010h], eax
jne short loc_5cb419
push esi
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
je near ptr loc_5cb521
mov ecx, dword ptr [edi + 4]
mov ebx, dword ptr [edi]
mov dword ptr [esp + 0Ch], ecx
mov ebp, ecx
loc_5cb419:
mov ecx, dword ptr [esi + 024h]
mov edi, dword ptr [esi + 0C4h]
dec ebp
mov dword ptr [esp + 0Ch], ebp
movzx ebp, byte ptr [ebx]
inc ebx
xor eax, eax
test ecx, ecx
jle short loc_5cb444
loc_5cb431:
mov edx, dword ptr [esp + 010h]
cmp edx, dword ptr [edi]
je short loc_5cb45e
mov ecx, dword ptr [esi + 024h]
inc eax
add edi, 054h
cmp eax, ecx
jl short loc_5cb431
loc_5cb444:
mov eax, dword ptr [esi]
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 014h], 5
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5cb45e:
mov ecx, dword ptr [esp + 014h]
mov dword ptr [ecx], edi
mov ecx, dword ptr [esp + 010h]
mov edx, ebp
sar edx, 4
and edx, 0Fh
mov dword ptr [edi + 014h], edx
and ebp, 0Fh
mov dword ptr [edi + 018h], ebp
mov eax, dword ptr [esi]
add eax, 018h
mov dword ptr [eax], ecx
mov edx, dword ptr [edi + 014h]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [edi + 018h]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 068h
mov eax, dword ptr [esi]
push 1
push esi
call dword ptr [eax + 4]
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 014h]
add esp, 8
inc eax
add edx, 4
cmp eax, ecx
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 014h], edx
jl near ptr loc_5cb3d4
loc_5cb4c8:
test ebp, ebp
jne short loc_5cb4e2
push esi
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
je short loc_5cb521
mov ecx, dword ptr [edi + 4]
mov ebx, dword ptr [edi]
mov dword ptr [esp + 0Ch], ecx
mov ebp, ecx
loc_5cb4e2:
movzx eax, byte ptr [ebx]
dec ebp
inc ebx
test ebp, ebp
mov dword ptr [esi + 016Ch], eax
jne short loc_5cb507
push esi
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
je short loc_5cb521
mov edx, dword ptr [edi + 4]
mov ebx, dword ptr [edi]
mov dword ptr [esp + 0Ch], edx
mov ebp, edx
loc_5cb507:
movzx eax, byte ptr [ebx]
dec ebp
inc ebx
test ebp, ebp
mov dword ptr [esi + 0170h], eax
jne short loc_5cb535
push esi
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
jne short loc_5cb52a
loc_5cb521:
pop edi
pop ebp
xor al, al
pop ebx
add esp, 018h
ret
loc_5cb52a:
mov eax, dword ptr [edi + 4]
mov ebx, dword ptr [edi]
mov dword ptr [esp + 0Ch], eax
mov ebp, eax
loc_5cb535:
movzx eax, byte ptr [ebx]
mov edx, dword ptr [esi + 016Ch]
mov ecx, eax
and eax, 0Fh
mov dword ptr [esi + 0178h], eax
mov eax, dword ptr [esi]
sar ecx, 4
add eax, 018h
and ecx, 0Fh
mov dword ptr [esi + 0174h], ecx
mov dword ptr [eax], edx
mov ecx, dword ptr [esi + 0170h]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [esi + 0174h]
mov dword ptr [eax + 8], edx
mov ecx, dword ptr [esi + 0178h]
mov dword ptr [eax + 0Ch], ecx
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 069h
mov eax, dword ptr [esi]
push 1
push esi
call dword ptr [eax + 4]
mov ecx, dword ptr [esi + 0194h]
add esp, 8
mov dword ptr [ecx + 010h], 0
mov eax, dword ptr [esi + 07Ch]
inc eax
inc ebx
mov dword ptr [esi + 07Ch], eax
dec ebp
mov dword ptr [edi], ebx
mov dword ptr [edi + 4], ebp
pop edi
pop ebp
mov al, 1
pop ebx
add esp, 018h
ret
db 090h
.text ends
end
