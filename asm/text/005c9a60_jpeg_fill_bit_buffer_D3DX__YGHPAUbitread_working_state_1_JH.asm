.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_fill_bit_buffer@D3DX@@YGHPAUbitread_working_state@1@JHH@Z
public loc_5c9a90
public loc_5c9aaa
public loc_5c9ab6
public loc_5c9ad0
public loc_5c9ae5
public loc_5c9b04
public loc_5c9b0b
public loc_5c9b11
public loc_5c9b46
public loc_5c9b63
.text segment byte public use32 'CODE'
?jpeg_fill_bit_buffer@D3DX@@YGHPAUbitread_working_state@1@JHH@Z:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
mov ebx, dword ptr [ebp + 010h]
mov eax, dword ptr [ebx + 017Ch]
test eax, eax
push esi
mov esi, dword ptr [ebp]
push edi
mov edi, dword ptr [ebp + 4]
jne near ptr loc_5c9b11
cmp dword ptr [esp + 01Ch], 019h
jge near ptr loc_5c9b63
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c9a90:
test edi, edi
jne short loc_5c9aaa
mov eax, dword ptr [ebx + 018h]
push ebx
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
je short loc_5c9b04
mov eax, dword ptr [ebx + 018h]
mov esi, dword ptr [eax]
mov edi, dword ptr [eax + 4]
loc_5c9aaa:
movzx eax, byte ptr [esi]
dec edi
inc esi
cmp eax, 0FFh
jne short loc_5c9ae5
loc_5c9ab6:
test edi, edi
jne short loc_5c9ad0
mov ecx, dword ptr [ebx + 018h]
push ebx
call dword ptr [ecx + 0Ch]
add esp, 4
test al, al
je short loc_5c9b04
mov eax, dword ptr [ebx + 018h]
mov esi, dword ptr [eax]
mov edi, dword ptr [eax + 4]
loc_5c9ad0:
movzx eax, byte ptr [esi]
dec edi
inc esi
cmp eax, 0FFh
je short loc_5c9ab6
test eax, eax
jne short loc_5c9b0b
mov eax, 0FFh
loc_5c9ae5:
mov edx, dword ptr [esp + 018h]
shl edx, 8
or edx, eax
mov eax, dword ptr [esp + 01Ch]
add eax, 8
cmp eax, 019h
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
jl short loc_5c9a90
jmp short loc_5c9b63
loc_5c9b04:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_5c9b0b:
mov dword ptr [ebx + 017Ch], eax
loc_5c9b11:
mov eax, dword ptr [esp + 01Ch]
cmp dword ptr [esp + 020h], eax
jle short loc_5c9b63
mov ecx, dword ptr [ebx + 0198h]
mov al, byte ptr [ecx + 8]
test al, al
jne short loc_5c9b46
mov edx, dword ptr [ebx]
mov dword ptr [edx + 014h], 075h
mov eax, dword ptr [ebx]
push -1
push ebx
call dword ptr [eax + 4]
mov ecx, dword ptr [ebx + 0198h]
add esp, 8
mov byte ptr [ecx + 8], 1
loc_5c9b46:
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 018h]
mov ecx, 019h
sub ecx, edx
shl eax, cl
mov dword ptr [esp + 01Ch], 019h
mov dword ptr [esp + 018h], eax
loc_5c9b63:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
mov dword ptr [ebp + 4], edi
pop edi
mov dword ptr [ebp], esi
pop esi
mov dword ptr [ebp + 0Ch], eax
mov dword ptr [ebp + 8], edx
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h
.text ends
end
