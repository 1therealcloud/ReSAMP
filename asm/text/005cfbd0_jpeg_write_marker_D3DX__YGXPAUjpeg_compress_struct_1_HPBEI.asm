.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_write_marker@D3DX@@YGXPAUjpeg_compress_struct@1@HPBEI@Z
public loc_5cfbf3
public loc_5cfc0c
public loc_5cfc37
public loc_5cfc46
.text segment byte public use32 'CODE'
?jpeg_write_marker@D3DX@@YGXPAUjpeg_compress_struct@1@HPBEI@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 0D0h]
test eax, eax
push edi
jne short loc_5cfbf3
mov eax, dword ptr [esi + 014h]
cmp eax, 065h
je short loc_5cfc0c
cmp eax, 066h
je short loc_5cfc0c
cmp eax, 067h
je short loc_5cfc0c
loc_5cfbf3:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5cfc0c:
mov edi, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 014Ch]
push edi
push edx
push esi
call dword ptr [ecx + 014h]
mov eax, dword ptr [esi + 014Ch]
mov ebx, dword ptr [eax + 018h]
add esp, 0Ch
test edi, edi
je short loc_5cfc46
push ebp
mov ebp, edi
mov edi, dword ptr [esp + 01Ch]
loc_5cfc37:
movzx ecx, byte ptr [edi]
push ecx
push esi
call ebx
add esp, 8
inc edi
dec ebp
jne short loc_5cfc37
pop ebp
loc_5cfc46:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
