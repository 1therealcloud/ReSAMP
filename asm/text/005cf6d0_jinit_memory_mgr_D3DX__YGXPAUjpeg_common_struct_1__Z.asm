.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?access_virt_barray@D3DX@@YGPAPAY0EA@FPAUjpeg_common_struct@1@PAUjvirt_barray_control@1@IIH@Z:near
extern ?access_virt_sarray@D3DX@@YGPAPAEPAUjpeg_common_struct@1@PAUjvirt_sarray_control@1@IIH@Z:near
extern ?alloc_barray@D3DX@@YGPAPAY0EA@FPAUjpeg_common_struct@1@HII@Z:near
extern ?alloc_large@D3DX@@YGPAXPAUjpeg_common_struct@1@HI@Z:near
extern ?alloc_sarray@D3DX@@YGPAPAEPAUjpeg_common_struct@1@HII@Z:near
extern ?alloc_small@D3DX@@YGPAXPAUjpeg_common_struct@1@HI@Z:near
extern ?free_pool@D3DX@@YGXPAUjpeg_common_struct@1@H@Z:near
extern ?jpeg_get_small@D3DX@@YGPAXPAUjpeg_common_struct@1@I@Z:near
extern ?jpeg_mem_init@D3DX@@YGJPAUjpeg_common_struct@1@@Z:near
extern ?jpeg_mem_term@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
extern ?realize_virt_arrays@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
extern ?request_virt_barray@D3DX@@YGPAUjvirt_barray_control@1@PAUjpeg_common_struct@1@HHIII@Z:near
extern ?request_virt_sarray@D3DX@@YGPAUjvirt_sarray_control@1@PAUjpeg_common_struct@1@HHIII@Z:near
extern ?self_destruct@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
extern aJpegmem:byte
extern aLdC:byte
extern sscanf:near
extern sub_8240c7:near
public ?jinit_memory_mgr@D3DX@@YGXPAUjpeg_common_struct@1@@Z
public loc_5cf714
public loc_5cf776
public loc_5cf7cf
public loc_5cf7e7
public loc_5cf7f4
.text segment byte public use32 'CODE'
?jinit_memory_mgr@D3DX@@YGXPAUjpeg_common_struct@1@@Z:
push ecx
push ebx
push esi
push edi
mov edi, dword ptr [esp + 014h]
xor ebx, ebx
push edi
mov dword ptr [edi + 4], ebx
call near ptr ?jpeg_mem_init@D3DX@@YGJPAUjpeg_common_struct@1@@Z
push 054h
push edi
mov dword ptr [esp + 018h], eax
call near ptr ?jpeg_get_small@D3DX@@YGPAXPAUjpeg_common_struct@1@I@Z
mov esi, eax
add esp, 0Ch
cmp esi, ebx
jne short loc_5cf714
push edi
call near ptr ?jpeg_mem_term@D3DX@@YGXPAUjpeg_common_struct@1@@Z
mov eax, dword ptr [edi]
mov dword ptr [eax + 014h], 036h
mov ecx, dword ptr [edi]
mov dword ptr [ecx + 018h], ebx
mov edx, dword ptr [edi]
push edi
call dword ptr [edx]
add esp, 8
loc_5cf714:
mov dword ptr [esi], offset ?alloc_small@D3DX@@YGPAXPAUjpeg_common_struct@1@HI@Z
mov dword ptr [esi + 4], offset ?alloc_large@D3DX@@YGPAXPAUjpeg_common_struct@1@HI@Z
mov dword ptr [esi + 8], offset ?alloc_sarray@D3DX@@YGPAPAEPAUjpeg_common_struct@1@HII@Z
mov dword ptr [esi + 0Ch], offset ?alloc_barray@D3DX@@YGPAPAY0EA@FPAUjpeg_common_struct@1@HII@Z
mov dword ptr [esi + 010h], offset ?request_virt_sarray@D3DX@@YGPAUjvirt_sarray_control@1@PAUjpeg_common_struct@1@HHIII@Z
mov dword ptr [esi + 014h], offset ?request_virt_barray@D3DX@@YGPAUjvirt_barray_control@1@PAUjpeg_common_struct@1@HHIII@Z
mov dword ptr [esi + 018h], offset ?realize_virt_arrays@D3DX@@YGXPAUjpeg_common_struct@1@@Z
mov dword ptr [esi + 01Ch], offset ?access_virt_sarray@D3DX@@YGPAPAEPAUjpeg_common_struct@1@PAUjvirt_sarray_control@1@IIH@Z
mov dword ptr [esi + 020h], offset ?access_virt_barray@D3DX@@YGPAPAY0EA@FPAUjpeg_common_struct@1@PAUjvirt_barray_control@1@IIH@Z
mov dword ptr [esi + 024h], offset ?free_pool@D3DX@@YGXPAUjpeg_common_struct@1@H@Z
mov dword ptr [esi + 028h], offset ?self_destruct@D3DX@@YGXPAUjpeg_common_struct@1@@Z
mov dword ptr [esi + 030h], 03B9ACA00h
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esi + 02Ch], eax
lea eax, [esi + 040h]
mov ecx, 2
loc_5cf776:
mov dword ptr [eax - 8], ebx
mov dword ptr [eax], ebx
sub eax, 4
dec ecx
jne short loc_5cf776
mov dword ptr [esi + 044h], ebx
mov dword ptr [esi + 048h], ebx
mov dword ptr [esi + 04Ch], 054h
push offset aJpegmem
mov dword ptr [edi + 4], esi
call near ptr sub_8240c7
add esp, 4
cmp eax, ebx
je short loc_5cf7f4
lea ecx, [esp + 014h]
push ecx
lea edx, [esp + 010h]
push edx
push offset aLdC
push eax
mov byte ptr [esp + 024h], 078h
call near ptr sscanf
add esp, 010h
test eax, eax
jle short loc_5cf7f4
mov al, byte ptr [esp + 014h]
cmp al, 06Dh
je short loc_5cf7cf
cmp al, 04Dh
jne short loc_5cf7e7
loc_5cf7cf:
mov eax, dword ptr [esp + 0Ch]
imul eax, eax, 03E8h
imul eax, eax, 03E8h
pop edi
mov dword ptr [esi + 02Ch], eax
pop esi
pop ebx
pop ecx
ret
loc_5cf7e7:
mov eax, dword ptr [esp + 0Ch]
imul eax, eax, 03E8h
mov dword ptr [esi + 02Ch], eax
loc_5cf7f4:
pop edi
pop esi
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
