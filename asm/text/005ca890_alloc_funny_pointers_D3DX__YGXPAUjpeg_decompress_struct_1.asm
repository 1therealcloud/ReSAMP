.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?alloc_funny_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5ca8e0
public loc_5ca931
.text segment byte public use32 'CODE'
?alloc_funny_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
sub esp, 0Ch
mov ecx, dword ptr [esi + 024h]
mov eax, dword ptr [esi + 4]
push ebx
push ebp
mov ebp, dword ptr [esi + 0118h]
push edi
mov edi, dword ptr [esi + 0184h]
shl ecx, 3
push ecx
push 1
push esi
mov dword ptr [esp + 020h], edi
call dword ptr [eax]
mov dword ptr [edi + 020h], eax
mov edx, dword ptr [esi + 024h]
lea eax, [eax + edx*4]
mov dword ptr [edi + 024h], eax
mov ecx, dword ptr [esi + 024h]
mov eax, dword ptr [esi + 0C4h]
add esp, 0Ch
xor ebx, ebx
test ecx, ecx
jle short loc_5ca931
add ebp, 4
mov dword ptr [esp + 0Ch], ebp
lea ebp, [eax + 0Ch]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5ca8e0:
mov eax, dword ptr [ebp + 018h]
imul eax, dword ptr [ebp]
cdq
idiv dword ptr [esi + 0118h]
mov edi, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esi + 4]
imul edi, eax
lea edx, [edi*8]
push edx
push 1
push esi
mov dword ptr [esp + 01Ch], eax
call dword ptr [ecx]
mov ecx, dword ptr [esp + 01Ch]
lea eax, [eax + ecx*4]
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [ecx + 020h]
mov dword ptr [edx + ebx*4], eax
mov ecx, dword ptr [ecx + 024h]
lea eax, [eax + edi*4]
add esp, 0Ch
mov dword ptr [ecx + ebx*4], eax
mov eax, dword ptr [esi + 024h]
inc ebx
add ebp, 054h
cmp ebx, eax
jl short loc_5ca8e0
loc_5ca931:
pop edi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
