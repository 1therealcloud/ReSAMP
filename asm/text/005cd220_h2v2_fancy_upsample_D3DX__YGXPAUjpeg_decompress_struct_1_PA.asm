.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?h2v2_fancy_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z
public loc_5cd250
public loc_5cd256
public loc_5cd261
public loc_5cd264
public loc_5cd2c0
public loc_5cd2f4
public loc_5cd344
.text segment byte public use32 'CODE'
?h2v2_fancy_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z:
sub esp, 010h
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [edx + 0114h]
xor eax, eax
test ecx, ecx
jle near ptr loc_5cd344
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 028h]
push edi
mov dword ptr [esp + 030h], esi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5cd250:
xor ecx, ecx
mov dword ptr [esp + 014h], ecx
loc_5cd256:
test ecx, ecx
mov ebp, dword ptr [esi]
jne short loc_5cd261
mov edi, dword ptr [esi - 4]
jmp short loc_5cd264
loc_5cd261:
mov edi, dword ptr [esi + 4]
loc_5cd264:
movzx esi, byte ptr [ebp]
movzx edx, byte ptr [edi]
mov ecx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [ecx + eax*4]
inc eax
lea esi, [esi + esi*2]
add esi, edx
movzx edx, byte ptr [edi + 1]
inc edi
inc ebp
mov dword ptr [esp + 018h], eax
movzx eax, byte ptr [ebp]
lea eax, [eax + eax*2]
add eax, edx
lea edx, [esi*4 + 8]
sar edx, 4
mov byte ptr [ecx], dl
inc edi
lea edx, [eax + esi*2]
lea edx, [esi + edx*1 + 7]
sar edx, 4
inc ebp
inc ecx
mov byte ptr [ecx], dl
mov edx, dword ptr [esp + 028h]
mov edx, dword ptr [edx + 028h]
inc ecx
sub edx, 2
mov ebx, esi
mov esi, eax
je short loc_5cd2f4
mov dword ptr [esp + 010h], edx
jmp short loc_5cd2c0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5cd2c0:
movzx eax, byte ptr [ebp]
movzx edx, byte ptr [edi]
lea eax, [eax + eax*2]
add eax, edx
lea edx, [esi + esi*2]
lea ebx, [edx + ebx*1 + 8]
sar ebx, 4
inc edi
mov byte ptr [ecx], bl
lea edx, [edx + eax*1 + 7]
inc ebp
sar edx, 4
inc ecx
mov byte ptr [ecx], dl
mov edx, dword ptr [esp + 010h]
inc ecx
dec edx
mov ebx, esi
mov esi, eax
mov dword ptr [esp + 010h], edx
jne short loc_5cd2c0
loc_5cd2f4:
mov esi, dword ptr [esp + 030h]
lea edx, [ebx + eax*2]
lea edx, [eax + edx*1 + 8]
sar edx, 4
lea eax, [eax*4 + 7]
sar eax, 4
mov byte ptr [ecx], dl
mov byte ptr [ecx + 1], al
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
inc ecx
cmp ecx, 2
mov dword ptr [esp + 014h], ecx
jl near ptr loc_5cd256
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [ecx + 0114h]
add esi, 4
cmp eax, edx
mov dword ptr [esp + 030h], esi
jl near ptr loc_5cd250
pop edi
pop esi
pop ebp
pop ebx
loc_5cd344:
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
