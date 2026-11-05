.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?alloc_barray@D3DX@@YGPAPAY0EA@FPAUjpeg_common_struct@1@HII@Z:near
extern ?alloc_sarray@D3DX@@YGPAPAEPAUjpeg_common_struct@1@HII@Z:near
extern ?jpeg_mem_available@D3DX@@YGJPAUjpeg_common_struct@1@JJJ@Z:near
extern ?jpeg_open_backing_store@D3DX@@YGXPAUjpeg_common_struct@1@PAUbacking_store_struct@1@J@Z:near
public ?realize_virt_arrays@D3DX@@YGXPAUjpeg_common_struct@1@@Z
public loc_5cf030
public loc_5cf048
public loc_5cf04f
public loc_5cf056
public loc_5cf074
public loc_5cf07b
public loc_5cf09d
public loc_5cf0ab
public loc_5cf0b6
public loc_5cf0d2
public loc_5cf0f0
public loc_5cf11a
public loc_5cf121
public loc_5cf130
public loc_5cf14c
public loc_5cf16d
public loc_5cf197
public loc_5cf19e
.text segment byte public use32 'CODE'
?realize_virt_arrays@D3DX@@YGXPAUjpeg_common_struct@1@@Z:
push ebx
mov ebx, dword ptr [esp + 8]
mov edx, dword ptr [ebx + 4]
mov eax, dword ptr [edx + 044h]
push ebp
push esi
push edi
xor esi, esi
xor edi, edi
test eax, eax
mov dword ptr [esp + 014h], edx
je short loc_5cf04f
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5cf030:
cmp dword ptr [eax], 0
jne short loc_5cf048
mov ecx, dword ptr [eax + 8]
mov ebp, dword ptr [eax + 0Ch]
imul ebp, ecx
add esi, ebp
mov ebp, dword ptr [eax + 4]
imul ebp, ecx
add edi, ebp
loc_5cf048:
mov eax, dword ptr [eax + 024h]
test eax, eax
jne short loc_5cf030
loc_5cf04f:
mov eax, dword ptr [edx + 048h]
test eax, eax
je short loc_5cf07b
loc_5cf056:
cmp dword ptr [eax], 0
jne short loc_5cf074
mov ecx, dword ptr [eax + 8]
mov ebp, dword ptr [eax + 0Ch]
imul ebp, ecx
shl ebp, 7
add esi, ebp
mov ebp, dword ptr [eax + 4]
imul ebp, ecx
shl ebp, 7
add edi, ebp
loc_5cf074:
mov eax, dword ptr [eax + 024h]
test eax, eax
jne short loc_5cf056
loc_5cf07b:
test esi, esi
jle near ptr loc_5cf19e
mov eax, dword ptr [edx + 04Ch]
push eax
push edi
push esi
push ebx
call near ptr ?jpeg_mem_available@D3DX@@YGJPAUjpeg_common_struct@1@JJJ@Z
add esp, 010h
cmp eax, edi
jl short loc_5cf09d
mov ebp, 03B9ACA00h
jmp short loc_5cf0ab
loc_5cf09d:
cdq
idiv esi
mov ebp, eax
test ebp, ebp
jg short loc_5cf0ab
mov ebp, 1
loc_5cf0ab:
mov ecx, dword ptr [esp + 014h]
mov esi, dword ptr [ecx + 044h]
test esi, esi
je short loc_5cf121
loc_5cf0b6:
cmp dword ptr [esi], 0
jne short loc_5cf11a
mov edi, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 0Ch]
xor edx, edx
lea eax, [edi - 1]
div ecx
inc eax
cmp eax, ebp
jg short loc_5cf0d2
mov dword ptr [esi + 010h], edi
jmp short loc_5cf0f0
loc_5cf0d2:
mov edx, dword ptr [esi + 8]
imul ecx, ebp
imul edx, edi
push edx
lea eax, [esi + 028h]
push eax
push ebx
mov dword ptr [esi + 010h], ecx
call near ptr ?jpeg_open_backing_store@D3DX@@YGXPAUjpeg_common_struct@1@PAUbacking_store_struct@1@J@Z
add esp, 0Ch
mov byte ptr [esi + 022h], 1
loc_5cf0f0:
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esi + 8]
push ecx
push edx
push 1
push ebx
call near ptr ?alloc_sarray@D3DX@@YGPAPAEPAUjpeg_common_struct@1@HII@Z
mov dword ptr [esi], eax
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [eax + 050h]
add esp, 010h
xor eax, eax
mov dword ptr [esi + 014h], ecx
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], eax
mov byte ptr [esi + 021h], al
loc_5cf11a:
mov esi, dword ptr [esi + 024h]
test esi, esi
jne short loc_5cf0b6
loc_5cf121:
mov edx, dword ptr [esp + 014h]
mov esi, dword ptr [edx + 048h]
test esi, esi
je short loc_5cf19e
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5cf130:
cmp dword ptr [esi], 0
jne short loc_5cf197
mov edi, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 0Ch]
xor edx, edx
lea eax, [edi - 1]
div ecx
inc eax
cmp eax, ebp
jg short loc_5cf14c
mov dword ptr [esi + 010h], edi
jmp short loc_5cf16d
loc_5cf14c:
mov eax, dword ptr [esi + 8]
imul ecx, ebp
imul eax, edi
shl eax, 7
mov dword ptr [esi + 010h], ecx
push eax
lea ecx, [esi + 028h]
push ecx
push ebx
call near ptr ?jpeg_open_backing_store@D3DX@@YGXPAUjpeg_common_struct@1@PAUbacking_store_struct@1@J@Z
add esp, 0Ch
mov byte ptr [esi + 022h], 1
loc_5cf16d:
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [esi + 8]
push edx
push eax
push 1
push ebx
call near ptr ?alloc_barray@D3DX@@YGPAPAY0EA@FPAUjpeg_common_struct@1@HII@Z
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi], eax
mov edx, dword ptr [ecx + 050h]
add esp, 010h
xor eax, eax
mov dword ptr [esi + 014h], edx
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], eax
mov byte ptr [esi + 021h], al
loc_5cf197:
mov esi, dword ptr [esi + 024h]
test esi, esi
jne short loc_5cf130
loc_5cf19e:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
