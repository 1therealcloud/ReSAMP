.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?alloc_small@D3DX@@YGPAXPAUjpeg_common_struct@1@HI@Z:near
public ?request_virt_barray@D3DX@@YGPAUjvirt_barray_control@1@PAUjpeg_common_struct@1@HHIII@Z
public loc_5cefc9
.text segment byte public use32 'CODE'
?request_virt_barray@D3DX@@YGPAUjvirt_barray_control@1@PAUjpeg_common_struct@1@HHIII@Z:
push ebx
mov ebx, dword ptr [esp + 0Ch]
cmp ebx, 1
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esi + 4]
je short loc_5cefc9
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 0Eh
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 018h], ebx
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5cefc9:
push 078h
push ebx
push esi
call near ptr ?alloc_small@D3DX@@YGPAXPAUjpeg_common_struct@1@HI@Z
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 8], edx
mov dl, byte ptr [esp + 024h]
mov dword ptr [eax], 0
mov dword ptr [eax + 0Ch], ecx
mov byte ptr [eax + 020h], dl
mov byte ptr [eax + 022h], 0
mov ecx, dword ptr [edi + 048h]
add esp, 0Ch
mov dword ptr [eax + 024h], ecx
mov dword ptr [edi + 048h], eax
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
