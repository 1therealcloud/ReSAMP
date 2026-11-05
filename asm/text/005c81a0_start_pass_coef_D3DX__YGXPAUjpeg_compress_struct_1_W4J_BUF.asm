.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?start_pass_coef@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z_0
public loc_5c81c4
public loc_5c8201
public loc_5c8204
.text segment byte public use32 'CODE'
?start_pass_coef@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z_0:
cmp dword ptr [esp + 8], 2
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esi + 0148h]
je short loc_5c81c4
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 4
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c81c4:
xor ecx, ecx
mov dword ptr [edi + 8], ecx
mov edi, dword ptr [esi + 0E4h]
mov eax, dword ptr [esi + 0148h]
mov edx, 1
cmp edi, edx
jg short loc_5c8204
mov edx, dword ptr [esi + 0E0h]
mov edi, dword ptr [eax + 8]
dec edx
cmp edi, edx
mov edx, dword ptr [esi + 0E8h]
jae short loc_5c8201
mov edx, dword ptr [edx + 0Ch]
pop edi
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
pop esi
ret
loc_5c8201:
mov edx, dword ptr [edx + 048h]
loc_5c8204:
pop edi
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
pop esi
ret
.text ends
end
