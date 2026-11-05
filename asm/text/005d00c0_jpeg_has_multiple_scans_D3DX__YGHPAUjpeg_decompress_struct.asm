.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_has_multiple_scans@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5d00d6
public loc_5d00fa
.text segment byte public use32 'CODE'
?jpeg_has_multiple_scans@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
cmp eax, 0CAh
jl short loc_5d00d6
cmp eax, 0D2h
jle short loc_5d00fa
loc_5d00d6:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
mov ecx, dword ptr [esi + 0190h]
mov al, byte ptr [ecx + 010h]
add esp, 4
pop esi
ret
loc_5d00fa:
mov edx, dword ptr [esi + 0190h]
mov al, byte ptr [edx + 010h]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
