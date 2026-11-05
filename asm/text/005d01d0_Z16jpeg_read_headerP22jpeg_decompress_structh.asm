.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_abort@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
extern ?jpeg_consume_input@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
public _Z16jpeg_read_headerP22jpeg_decompress_structh
public loc_5d01ff
public loc_5d0229
public loc_5d0239
public loc_5d023e
.text segment byte public use32 'CODE'
_Z16jpeg_read_headerP22jpeg_decompress_structh:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
cmp eax, 0C8h
je short loc_5d01ff
cmp eax, 0C9h
je short loc_5d01ff
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5d01ff:
push esi
call near ptr ?jpeg_consume_input@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
mov ecx, eax
add esp, 4
dec ecx
je short loc_5d0239
dec ecx
jne short loc_5d023e
mov al, byte ptr [esp + 0Ch]
test al, al
je short loc_5d0229
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 033h
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5d0229:
push esi
call near ptr ?jpeg_abort@D3DX@@YGXPAUjpeg_common_struct@1@@Z
add esp, 4
mov eax, 2
pop esi
ret
loc_5d0239:
mov eax, 1
loc_5d023e:
pop esi
ret
.text ends
end
