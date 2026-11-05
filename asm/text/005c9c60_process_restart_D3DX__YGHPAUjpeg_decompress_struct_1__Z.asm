.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?process_restart@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5c9c9b
public loc_5c9cb0
public loc_5c9cc4
public loc_5c9cdb
.text segment byte public use32 'CODE'
?process_restart@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
mov ecx, dword ptr [esi + 0194h]
push edi
mov edi, dword ptr [esi + 0198h]
mov eax, dword ptr [edi + 010h]
cdq
and edx, 7
add eax, edx
mov edx, dword ptr [ecx + 014h]
sar eax, 3
add edx, eax
mov dword ptr [ecx + 014h], edx
mov dword ptr [edi + 010h], 0
mov eax, dword ptr [esi + 0194h]
push esi
call dword ptr [eax + 8]
add esp, 4
test al, al
jne short loc_5c9c9b
pop edi
ret
loc_5c9c9b:
mov ecx, dword ptr [esi + 0124h]
xor eax, eax
test ecx, ecx
jle short loc_5c9cc4
lea ecx, [edi + 014h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c9cb0:
mov dword ptr [ecx], 0
mov edx, dword ptr [esi + 0124h]
inc eax
add ecx, 4
cmp eax, edx
jl short loc_5c9cb0
loc_5c9cc4:
mov ecx, dword ptr [esi + 0FCh]
mov dword ptr [edi + 024h], ecx
mov eax, dword ptr [esi + 017Ch]
test eax, eax
jne short loc_5c9cdb
mov byte ptr [edi + 8], 0
loc_5c9cdb:
mov al, 1
pop edi
ret
db 090h
.text ends
end
