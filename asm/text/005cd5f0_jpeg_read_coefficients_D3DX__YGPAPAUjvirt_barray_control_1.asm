.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?transdecode_master_selection@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
public ?jpeg_read_coefficients@D3DX@@YGPAPAUjvirt_barray_control@1@PAUjpeg_decompress_struct@1@@Z
public loc_5cd60a
public loc_5cd613
public loc_5cd620
public loc_5cd646
public loc_5cd661
public loc_5cd668
public loc_5cd679
public loc_5cd68b
public loc_5cd6a4
.text segment byte public use32 'CODE'
?jpeg_read_coefficients@D3DX@@YGPAPAUjvirt_barray_control@1@PAUjpeg_decompress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
cmp dword ptr [esi + 014h], 0CAh
jne short loc_5cd60a
call near ptr ?transdecode_master_selection@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov dword ptr [esi + 014h], 0D1h
loc_5cd60a:
cmp dword ptr [esi + 014h], 0D1h
jne short loc_5cd668
loc_5cd613:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_5cd620
push esi
call dword ptr [eax]
add esp, 4
loc_5cd620:
mov eax, dword ptr [esi + 0190h]
push esi
call dword ptr [eax]
add esp, 4
test eax, eax
je short loc_5cd6a4
cmp eax, 2
je short loc_5cd661
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_5cd613
cmp eax, 3
je short loc_5cd646
cmp eax, 1
jne short loc_5cd613
loc_5cd646:
inc dword ptr [ecx + 4]
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax + 8]
cmp dword ptr [eax + 4], ecx
jl short loc_5cd613
mov edx, dword ptr [esi + 011Ch]
add edx, ecx
mov dword ptr [eax + 8], edx
jmp short loc_5cd613
loc_5cd661:
mov dword ptr [esi + 014h], 0D2h
loc_5cd668:
mov eax, dword ptr [esi + 014h]
cmp eax, 0D2h
je short loc_5cd679
cmp eax, 0CFh
jne short loc_5cd68b
loc_5cd679:
mov al, byte ptr [esi + 040h]
test al, al
je short loc_5cd68b
mov eax, dword ptr [esi + 0188h]
mov eax, dword ptr [eax + 010h]
pop esi
ret
loc_5cd68b:
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 014h
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 014h]
mov dword ptr [edx + 018h], eax
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5cd6a4:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
