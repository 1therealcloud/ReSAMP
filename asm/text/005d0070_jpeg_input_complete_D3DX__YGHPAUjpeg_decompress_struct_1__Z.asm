.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_input_complete@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5d0086
public loc_5d00aa
.text segment byte public use32 'CODE'
?jpeg_input_complete@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
cmp eax, 0C8h
jl short loc_5d0086
cmp eax, 0D2h
jle short loc_5d00aa
loc_5d0086:
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
mov ecx, dword ptr [esi + 0190h]
mov al, byte ptr [ecx + 011h]
add esp, 4
pop esi
ret
loc_5d00aa:
mov edx, dword ptr [esi + 0190h]
mov al, byte ptr [edx + 011h]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
