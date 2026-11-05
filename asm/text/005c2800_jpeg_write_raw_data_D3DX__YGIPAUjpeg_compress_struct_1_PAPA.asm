.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_write_raw_data@D3DX@@YGIPAUjpeg_compress_struct@1@PAPAPAEI@Z
public loc_5c2824
public loc_5c2847
public loc_5c2863
public loc_5c2877
public loc_5c289a
public loc_5c28b5
.text segment byte public use32 'CODE'
?jpeg_write_raw_data@D3DX@@YGIPAUjpeg_compress_struct@1@PAPAPAEI@Z:
push esi
mov esi, dword ptr [esp + 8]
cmp dword ptr [esi + 014h], 066h
je short loc_5c2824
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c2824:
mov ecx, dword ptr [esi + 0D0h]
cmp ecx, dword ptr [esi + 020h]
jb short loc_5c2847
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 07Bh
mov edx, dword ptr [esi]
push -1
push esi
call dword ptr [edx + 4]
add esp, 8
xor eax, eax
pop esi
ret
loc_5c2847:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_5c2863
mov dword ptr [eax + 4], ecx
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 020h]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [esi + 8]
push esi
call dword ptr [edx]
add esp, 4
loc_5c2863:
mov eax, dword ptr [esi + 013Ch]
mov cl, byte ptr [eax + 0Ch]
test cl, cl
je short loc_5c2877
push esi
call dword ptr [eax + 4]
add esp, 4
loc_5c2877:
mov eax, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esi + 0DCh]
shl edi, 3
cmp eax, edi
jae short loc_5c289a
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 017h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c289a:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esi + 0148h]
push eax
push esi
call dword ptr [edx + 4]
add esp, 8
test al, al
jne short loc_5c28b5
pop edi
xor eax, eax
pop esi
ret
loc_5c28b5:
add dword ptr [esi + 0D0h], edi
mov eax, edi
pop edi
pop esi
ret
.text ends
end
