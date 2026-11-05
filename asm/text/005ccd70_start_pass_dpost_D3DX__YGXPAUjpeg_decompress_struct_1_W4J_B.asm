.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?post_process_1pass@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEPAIIPAPAE2I@Z:near
public ?start_pass_dpost@D3DX@@YGXPAUjpeg_decompress_struct@1@W4J_BUF_MODE@1@@Z
public loc_5ccda0
public loc_5ccdd2
public loc_5ccdde
.text segment byte public use32 'CODE'
?start_pass_dpost@D3DX@@YGXPAUjpeg_decompress_struct@1@W4J_BUF_MODE@1@@Z:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
push ebx
xor ebx, ebx
cmp ecx, ebx
push esi
mov esi, dword ptr [eax + 018Ch]
je short loc_5ccda0
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 014h], 4
mov edx, dword ptr [eax]
push eax
call dword ptr [edx]
add esp, 4
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 014h], ebx
pop esi
pop ebx
ret
loc_5ccda0:
cmp byte ptr [eax + 04Ah], bl
je short loc_5ccdd2
cmp dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 4], offset ?post_process_1pass@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEPAIIPAPAE2I@Z
jne short loc_5ccdde
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 4]
push 1
push edx
mov edx, dword ptr [esi + 8]
push ebx
push edx
push eax
call dword ptr [ecx + 01Ch]
add esp, 014h
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 0Ch], eax
pop esi
pop ebx
ret
loc_5ccdd2:
mov eax, dword ptr [eax + 01A0h]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esi + 4], ecx
loc_5ccdde:
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 014h], ebx
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
