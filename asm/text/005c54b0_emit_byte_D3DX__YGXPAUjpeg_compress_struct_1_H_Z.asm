.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?emit_byte@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
public loc_5c54e5
.text segment byte public use32 'CODE'
?emit_byte@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov dl, byte ptr [esp + 4]
mov byte ptr [ecx], dl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c54e5
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c54e5
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 018h
mov ecx, dword ptr [esi]
mov dword ptr [esp + 4], esi
jmp dword ptr [ecx]
loc_5c54e5:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
