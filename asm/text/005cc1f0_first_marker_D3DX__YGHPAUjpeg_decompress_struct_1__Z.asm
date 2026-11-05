.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?first_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5cc214
public loc_5cc22c
public loc_5cc233
public loc_5cc23c
public loc_5cc254
public loc_5cc277
.text segment byte public use32 'CODE'
?first_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [ebp + 018h]
mov ebx, dword ptr [esi]
push edi
mov edi, dword ptr [esi + 4]
test edi, edi
jne short loc_5cc214
push ebp
call dword ptr [esi + 0Ch]
add esp, 4
test al, al
je short loc_5cc22c
mov ebx, dword ptr [esi]
mov edi, dword ptr [esi + 4]
loc_5cc214:
movzx ecx, byte ptr [ebx]
dec edi
inc ebx
test edi, edi
mov dword ptr [esp + 014h], ecx
jne short loc_5cc23c
push ebp
call dword ptr [esi + 0Ch]
add esp, 4
test al, al
jne short loc_5cc233
loc_5cc22c:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_5cc233:
mov ebx, dword ptr [esi]
mov edi, dword ptr [esi + 4]
mov ecx, dword ptr [esp + 014h]
loc_5cc23c:
movzx eax, byte ptr [ebx]
dec edi
inc ebx
cmp ecx, 0FFh
mov dword ptr [esp + 014h], eax
jne short loc_5cc254
cmp eax, 0D8h
je short loc_5cc277
loc_5cc254:
mov edx, dword ptr [ebp]
mov dword ptr [edx + 014h], 035h
mov edx, dword ptr [ebp]
mov dword ptr [edx + 018h], ecx
mov ecx, dword ptr [ebp]
mov dword ptr [ecx + 01Ch], eax
mov edx, dword ptr [ebp]
push ebp
call dword ptr [edx]
mov eax, dword ptr [esp + 018h]
add esp, 4
loc_5cc277:
mov dword ptr [ebp + 017Ch], eax
mov dword ptr [esi + 4], edi
pop edi
mov dword ptr [esi], ebx
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
