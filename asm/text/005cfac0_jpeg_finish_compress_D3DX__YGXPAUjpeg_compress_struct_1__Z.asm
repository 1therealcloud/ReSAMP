.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_abort@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
public ?jpeg_finish_compress@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5cfaef
public loc_5cfb0b
public loc_5cfb15
public loc_5cfb18
public loc_5cfb30
public loc_5cfb42
public loc_5cfb61
public loc_5cfb81
public loc_5cfb8c
public loc_5cfba8
.text segment byte public use32 'CODE'
?jpeg_finish_compress@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
cmp eax, 065h
je short loc_5cfaef
cmp eax, 066h
je short loc_5cfaef
cmp eax, 067h
je short loc_5cfb18
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
jmp short loc_5cfb15
loc_5cfaef:
mov ecx, dword ptr [esi + 0D0h]
cmp ecx, dword ptr [esi + 020h]
jae short loc_5cfb0b
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 043h
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5cfb0b:
mov ecx, dword ptr [esi + 013Ch]
push esi
call dword ptr [ecx + 8]
loc_5cfb15:
add esp, 4
loc_5cfb18:
mov eax, dword ptr [esi + 013Ch]
mov cl, byte ptr [eax + 0Dh]
test cl, cl
jne near ptr loc_5cfba8
push ebx
push edi
mov ebx, 018h
loc_5cfb30:
push esi
call dword ptr [eax]
mov eax, dword ptr [esi + 0E0h]
add esp, 4
xor edi, edi
test eax, eax
jbe short loc_5cfb8c
loc_5cfb42:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_5cfb61
mov dword ptr [eax + 4], edi
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [esi + 0E0h]
mov dword ptr [edx + 8], eax
mov ecx, dword ptr [esi + 8]
push esi
call dword ptr [ecx]
add esp, 4
loc_5cfb61:
mov edx, dword ptr [esi + 0148h]
push 0
push esi
call dword ptr [edx + 4]
add esp, 8
test al, al
jne short loc_5cfb81
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], ebx
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5cfb81:
mov eax, dword ptr [esi + 0E0h]
inc edi
cmp edi, eax
jb short loc_5cfb42
loc_5cfb8c:
mov edx, dword ptr [esi + 013Ch]
push esi
call dword ptr [edx + 8]
mov eax, dword ptr [esi + 013Ch]
mov cl, byte ptr [eax + 0Dh]
add esp, 4
test cl, cl
je short loc_5cfb30
pop edi
pop ebx
loc_5cfba8:
mov eax, dword ptr [esi + 014Ch]
push esi
call dword ptr [eax + 0Ch]
mov ecx, dword ptr [esi + 018h]
push esi
call dword ptr [ecx + 010h]
push esi
call near ptr ?jpeg_abort@D3DX@@YGXPAUjpeg_common_struct@1@@Z
add esp, 0Ch
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
