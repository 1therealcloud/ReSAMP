.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?start_iMCU_row@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c28fa
public loc_5c28fd
.text segment byte public use32 'CODE'
?start_iMCU_row@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
mov eax, dword ptr [ecx + 0148h]
push esi
mov esi, dword ptr [ecx + 0E4h]
mov edx, 1
cmp esi, edx
jg short loc_5c28fd
mov edx, dword ptr [ecx + 0E0h]
mov esi, dword ptr [eax + 8]
mov ecx, dword ptr [ecx + 0E8h]
dec edx
cmp esi, edx
jae short loc_5c28fa
mov edx, dword ptr [ecx + 0Ch]
xor ecx, ecx
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
pop esi
ret
loc_5c28fa:
mov edx, dword ptr [ecx + 048h]
loc_5c28fd:
xor ecx, ecx
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
