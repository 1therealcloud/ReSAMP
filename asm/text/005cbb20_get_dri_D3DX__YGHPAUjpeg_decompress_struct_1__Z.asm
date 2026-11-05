.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?get_dri@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5cbb44
public loc_5cbb66
public loc_5cbb85
public loc_5cbb99
public loc_5cbbb2
public loc_5cbbb9
public loc_5cbbbe
.text segment byte public use32 'CODE'
?get_dri@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [ebp + 018h]
mov ebx, dword ptr [esi + 4]
test ebx, ebx
push edi
mov edi, dword ptr [esi]
jne short loc_5cbb44
push ebp
call dword ptr [esi + 0Ch]
add esp, 4
test al, al
je short loc_5cbbb2
mov edi, dword ptr [esi]
mov ebx, dword ptr [esi + 4]
loc_5cbb44:
xor eax, eax
mov ah, byte ptr [edi]
dec ebx
inc edi
test ebx, ebx
mov dword ptr [esp + 014h], eax
jne short loc_5cbb66
push ebp
call dword ptr [esi + 0Ch]
add esp, 4
test al, al
je short loc_5cbbb2
mov edi, dword ptr [esi]
mov ebx, dword ptr [esi + 4]
mov eax, dword ptr [esp + 014h]
loc_5cbb66:
movzx ecx, byte ptr [edi]
dec ebx
add eax, ecx
inc edi
cmp eax, 4
je short loc_5cbb85
mov edx, dword ptr [ebp]
mov dword ptr [edx + 014h], 0Bh
mov eax, dword ptr [ebp]
push ebp
call dword ptr [eax]
add esp, 4
loc_5cbb85:
test ebx, ebx
jne short loc_5cbb99
push ebp
call dword ptr [esi + 0Ch]
add esp, 4
test al, al
je short loc_5cbbb2
mov edi, dword ptr [esi]
mov ebx, dword ptr [esi + 4]
loc_5cbb99:
xor ecx, ecx
mov ch, byte ptr [edi]
dec ebx
inc edi
test ebx, ebx
mov dword ptr [esp + 014h], ecx
jne short loc_5cbbbe
push ebp
call dword ptr [esi + 0Ch]
add esp, 4
test al, al
jne short loc_5cbbb9
loc_5cbbb2:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_5cbbb9:
mov edi, dword ptr [esi]
mov ebx, dword ptr [esi + 4]
loc_5cbbbe:
movzx edx, byte ptr [edi]
mov ecx, dword ptr [ebp]
mov eax, dword ptr [esp + 014h]
add eax, edx
mov dword ptr [ecx + 014h], 052h
mov edx, dword ptr [ebp]
mov dword ptr [esp + 014h], eax
mov dword ptr [edx + 018h], eax
mov eax, dword ptr [ebp]
push 1
push ebp
call dword ptr [eax + 4]
mov ecx, dword ptr [esp + 01Ch]
add esp, 8
inc edi
mov dword ptr [ebp + 0FCh], ecx
mov dword ptr [esi], edi
dec ebx
pop edi
mov dword ptr [esi + 4], ebx
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h
.text ends
end
