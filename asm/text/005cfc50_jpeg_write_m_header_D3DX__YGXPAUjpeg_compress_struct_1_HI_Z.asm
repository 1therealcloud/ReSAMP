.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_write_m_header@D3DX@@YGXPAUjpeg_compress_struct@1@HI@Z
public loc_5cfc71
public loc_5cfc8a
.text segment byte public use32 'CODE'
?jpeg_write_m_header@D3DX@@YGXPAUjpeg_compress_struct@1@HI@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0D0h]
test eax, eax
jne short loc_5cfc71
mov eax, dword ptr [esi + 014h]
cmp eax, 065h
je short loc_5cfc8a
cmp eax, 066h
je short loc_5cfc8a
cmp eax, 067h
je short loc_5cfc8a
loc_5cfc71:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5cfc8a:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esi + 014Ch]
push edx
push eax
push esi
call dword ptr [ecx + 014h]
add esp, 0Ch
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
