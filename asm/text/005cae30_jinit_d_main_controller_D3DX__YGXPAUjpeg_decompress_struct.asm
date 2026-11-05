.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?alloc_funny_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?start_pass_main@D3DX@@YGXPAUjpeg_decompress_struct@1@W4J_BUF_MODE@1@@Z:near
public ?jinit_d_main_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@H@Z
public loc_5cae6b
public loc_5cae92
public loc_5caea2
public loc_5caea8
public loc_5caec2
public loc_5caefb
.text segment byte public use32 'CODE'
?jinit_d_main_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@H@Z:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 4]
push 038h
push 1
push esi
call dword ptr [eax]
mov ebx, eax
mov al, byte ptr [esp + 020h]
add esp, 0Ch
test al, al
mov dword ptr [esi + 0184h], ebx
mov dword ptr [ebx], offset ?start_pass_main@D3DX@@YGXPAUjpeg_decompress_struct@1@W4J_BUF_MODE@1@@Z
je short loc_5cae6b
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 4
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5cae6b:
mov eax, dword ptr [esi + 01A0h]
mov cl, byte ptr [eax + 8]
test cl, cl
je short loc_5caea2
cmp dword ptr [esi + 0118h], 2
jge short loc_5cae92
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 02Fh
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5cae92:
call near ptr ?alloc_funny_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov eax, dword ptr [esi + 0118h]
add eax, 2
jmp short loc_5caea8
loc_5caea2:
mov eax, dword ptr [esi + 0118h]
loc_5caea8:
mov ecx, dword ptr [esi + 024h]
xor ebp, ebp
test ecx, ecx
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esi + 0C4h]
jle short loc_5caefb
push edi
lea edi, [eax + 024h]
add ebx, 8
loc_5caec2:
mov ecx, dword ptr [edi]
mov eax, dword ptr [edi - 018h]
imul eax, ecx
cdq
idiv dword ptr [esi + 0118h]
mov edx, dword ptr [esi + 4]
imul eax, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [edi - 8]
imul eax, ecx
push eax
push 1
push esi
call dword ptr [edx + 8]
add esp, 010h
mov dword ptr [ebx], eax
mov eax, dword ptr [esi + 024h]
inc ebp
add ebx, 4
add edi, 054h
cmp ebp, eax
jl short loc_5caec2
pop edi
loc_5caefb:
pop esi
pop ebp
pop ebx
ret
db 090h
.text ends
end
