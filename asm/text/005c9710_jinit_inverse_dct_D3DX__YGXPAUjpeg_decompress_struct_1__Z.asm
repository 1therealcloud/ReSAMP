.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?start_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
public ?jinit_inverse_dct@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5c9750
public loc_5c978c
.text segment byte public use32 'CODE'
?jinit_inverse_dct@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 4]
push 024h
push 1
push esi
call dword ptr [eax]
mov dword ptr [esi + 019Ch], eax
mov dword ptr [eax], offset ?start_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov edx, dword ptr [esi + 024h]
mov ecx, dword ptr [esi + 0C4h]
add esp, 0Ch
xor ebx, ebx
test edx, edx
jle short loc_5c978c
push ebp
add ecx, 050h
push edi
mov dword ptr [esp + 014h], ecx
lea ebp, [eax + 014h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c9750:
mov ecx, dword ptr [esi + 4]
push 0100h
push 1
push esi
call dword ptr [ecx]
mov edx, dword ptr [esp + 020h]
mov edi, eax
xor eax, eax
mov dword ptr [edx], edi
mov ecx, 040h
rep stosd
add esp, 0Ch
mov dword ptr [ebp], 0FFFFFFFFh
mov eax, dword ptr [esi + 024h]
inc ebx
add edx, 054h
add ebp, 4
cmp ebx, eax
mov dword ptr [esp + 014h], edx
jl short loc_5c9750
pop edi
pop ebp
loc_5c978c:
pop esi
pop ebx
ret
db 090h
.text ends
end
