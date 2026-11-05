.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?start_pass_main@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z:near
public ?jinit_c_main_controller@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
public loc_5c5463
public loc_5c5478
public loc_5c54a3
public loc_5c54a4
.text segment byte public use32 'CODE'
?jinit_c_main_controller@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push 028h
push 1
push esi
call dword ptr [eax]
mov dword ptr [esi + 0140h], eax
mov dword ptr [eax], offset ?start_pass_main@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z
mov cl, byte ptr [esi + 0B0h]
add esp, 0Ch
test cl, cl
jne short loc_5c54a4
mov cl, byte ptr [esp + 0Ch]
test cl, cl
je short loc_5c5463
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 4
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
pop esi
ret
loc_5c5463:
mov edx, dword ptr [esi + 03Ch]
mov ecx, dword ptr [esi + 044h]
push ebp
xor ebp, ebp
test edx, edx
jle short loc_5c54a3
push ebx
push edi
lea edi, [ecx + 01Ch]
lea ebx, [eax + 018h]
loc_5c5478:
mov ecx, dword ptr [edi - 010h]
mov edx, dword ptr [edi]
mov eax, dword ptr [esi + 4]
shl ecx, 3
push ecx
shl edx, 3
push edx
push 1
push esi
call dword ptr [eax + 8]
add esp, 010h
mov dword ptr [ebx], eax
mov eax, dword ptr [esi + 03Ch]
inc ebp
add ebx, 4
add edi, 054h
cmp ebp, eax
jl short loc_5c5478
pop edi
pop ebx
loc_5c54a3:
pop ebp
loc_5c54a4:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
