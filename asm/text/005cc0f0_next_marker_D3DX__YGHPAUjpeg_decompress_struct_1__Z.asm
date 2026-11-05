.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?next_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5cc100
public loc_5cc114
public loc_5cc120
public loc_5cc146
public loc_5cc152
public loc_5cc166
public loc_5cc18e
public loc_5cc195
public loc_5cc1de
.text segment byte public use32 'CODE'
?next_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
mov ebx, dword ptr [ebp + 018h]
push esi
mov esi, dword ptr [ebx + 4]
push edi
mov edi, dword ptr [ebx]
loc_5cc100:
test esi, esi
jne short loc_5cc114
push ebp
call dword ptr [ebx + 0Ch]
add esp, 4
test al, al
je short loc_5cc18e
mov edi, dword ptr [ebx]
mov esi, dword ptr [ebx + 4]
loc_5cc114:
movzx eax, byte ptr [edi]
dec esi
inc edi
cmp eax, 0FFh
je short loc_5cc152
loc_5cc120:
mov eax, dword ptr [ebp + 0194h]
mov ecx, dword ptr [eax + 014h]
inc ecx
test esi, esi
mov dword ptr [eax + 014h], ecx
mov dword ptr [ebx], edi
mov dword ptr [ebx + 4], esi
jne short loc_5cc146
push ebp
call dword ptr [ebx + 0Ch]
add esp, 4
test al, al
je short loc_5cc18e
mov edi, dword ptr [ebx]
mov esi, dword ptr [ebx + 4]
loc_5cc146:
movzx eax, byte ptr [edi]
dec esi
inc edi
cmp eax, 0FFh
jne short loc_5cc120
loc_5cc152:
test esi, esi
jne short loc_5cc166
push ebp
call dword ptr [ebx + 0Ch]
add esp, 4
test al, al
je short loc_5cc18e
mov edi, dword ptr [ebx]
mov esi, dword ptr [ebx + 4]
loc_5cc166:
movzx eax, byte ptr [edi]
dec esi
inc edi
cmp eax, 0FFh
mov dword ptr [esp + 014h], eax
je short loc_5cc152
test eax, eax
jne short loc_5cc195
mov eax, dword ptr [ebp + 0194h]
add dword ptr [eax + 014h], 2
mov dword ptr [ebx], edi
mov dword ptr [ebx + 4], esi
jmp near ptr loc_5cc100
loc_5cc18e:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_5cc195:
mov ecx, dword ptr [ebp + 0194h]
mov edx, dword ptr [ecx + 014h]
test edx, edx
je short loc_5cc1de
mov edx, dword ptr [ebp]
mov dword ptr [edx + 014h], 074h
mov ecx, dword ptr [ebp + 0194h]
mov edx, dword ptr [ebp]
mov ecx, dword ptr [ecx + 014h]
mov dword ptr [edx + 018h], ecx
mov edx, dword ptr [ebp]
mov dword ptr [edx + 01Ch], eax
mov eax, dword ptr [ebp]
push -1
push ebp
call dword ptr [eax + 4]
mov ecx, dword ptr [ebp + 0194h]
mov eax, dword ptr [esp + 01Ch]
add esp, 8
mov dword ptr [ecx + 014h], 0
loc_5cc1de:
mov dword ptr [ebp + 017Ch], eax
mov dword ptr [ebx], edi
pop edi
mov dword ptr [ebx + 4], esi
pop esi
pop ebp
mov al, 1
pop ebx
ret
.text ends
end
