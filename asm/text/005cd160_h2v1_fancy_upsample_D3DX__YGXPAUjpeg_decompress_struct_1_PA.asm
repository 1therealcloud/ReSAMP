.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?h2v1_fancy_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z
public loc_5cd18a
public loc_5cd190
public loc_5cd1c0
public loc_5cd1e5
public loc_5cd213
.text segment byte public use32 'CODE'
?h2v1_fancy_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 4]
push ebx
push edi
mov edi, dword ptr [eax]
mov eax, dword ptr [ecx + 0114h]
xor ebx, ebx
test eax, eax
jle near ptr loc_5cd213
mov eax, dword ptr [esp + 014h]
push ebp
sub eax, edi
push esi
mov dword ptr [esp + 020h], eax
jmp short loc_5cd190
loc_5cd18a:
mov eax, dword ptr [esp + 020h]
mov edi, edi
loc_5cd190:
mov ecx, dword ptr [eax + edi*1]
movzx edx, byte ptr [ecx]
mov eax, dword ptr [edi]
mov byte ptr [eax], dl
movzx esi, byte ptr [ecx + 1]
inc ecx
lea edx, [edx + edx*2]
lea edx, [edx + esi*1 + 2]
sar edx, 2
inc eax
mov byte ptr [eax], dl
mov edx, dword ptr [esp + 018h]
mov edx, dword ptr [edx + 028h]
inc eax
sub edx, 2
je short loc_5cd1e5
mov ebp, edx
jmp short loc_5cd1c0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5cd1c0:
movzx edx, byte ptr [ecx]
lea esi, [edx + edx*2]
movzx edx, byte ptr [ecx - 1]
inc ecx
lea edx, [edx + esi*1 + 1]
sar edx, 2
mov byte ptr [eax], dl
movzx edx, byte ptr [ecx]
inc eax
lea edx, [edx + esi*1 + 2]
sar edx, 2
mov byte ptr [eax], dl
inc eax
dec ebp
jne short loc_5cd1c0
loc_5cd1e5:
movzx edx, byte ptr [ecx]
movzx ecx, byte ptr [ecx - 1]
lea esi, [edx + edx*2]
lea ecx, [ecx + esi*1 + 1]
sar ecx, 2
mov byte ptr [eax], cl
mov byte ptr [eax + 1], dl
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [edx + 0114h]
inc ebx
add edi, 4
cmp ebx, eax
jl near ptr loc_5cd18a
pop esi
pop ebp
loc_5cd213:
pop edi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
