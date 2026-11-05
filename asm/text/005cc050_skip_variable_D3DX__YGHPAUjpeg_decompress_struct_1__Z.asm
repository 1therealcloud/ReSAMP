.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?skip_variable@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5cc074
public loc_5cc08d
public loc_5cc094
public loc_5cc099
public loc_5cc0e6
.text segment byte public use32 'CODE'
?skip_variable@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esi + 018h]
mov ebp, dword ptr [edi + 4]
test ebp, ebp
mov ebx, dword ptr [edi]
jne short loc_5cc074
push esi
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
je short loc_5cc08d
mov ebx, dword ptr [edi]
mov ebp, dword ptr [edi + 4]
loc_5cc074:
xor eax, eax
mov ah, byte ptr [ebx]
dec ebp
inc ebx
test ebp, ebp
mov dword ptr [esp + 014h], eax
jne short loc_5cc099
push esi
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
jne short loc_5cc094
loc_5cc08d:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_5cc094:
mov ebx, dword ptr [edi]
mov ebp, dword ptr [edi + 4]
loc_5cc099:
movzx ecx, byte ptr [ebx]
mov edx, dword ptr [esp + 014h]
lea eax, [edx + ecx*1 - 2]
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 05Bh
mov edx, dword ptr [esi]
mov ecx, dword ptr [esi + 017Ch]
mov dword ptr [edx + 018h], ecx
mov edx, dword ptr [esi]
mov dword ptr [esp + 014h], eax
mov dword ptr [edx + 01Ch], eax
mov eax, dword ptr [esi]
push 1
push esi
call dword ptr [eax + 4]
mov eax, dword ptr [esp + 01Ch]
add esp, 8
inc ebx
dec ebp
test eax, eax
mov dword ptr [edi], ebx
mov dword ptr [edi + 4], ebp
jle short loc_5cc0e6
mov ecx, dword ptr [esi + 018h]
push eax
push esi
call dword ptr [ecx + 010h]
add esp, 8
loc_5cc0e6:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h,090h
.text ends
end
