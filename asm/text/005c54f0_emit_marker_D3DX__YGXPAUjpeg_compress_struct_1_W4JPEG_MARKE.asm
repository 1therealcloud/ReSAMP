.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z
public loc_5c5522
public loc_5c5557
.text segment byte public use32 'CODE'
?emit_marker@D3DX@@YGXPAUjpeg_compress_struct@1@W4JPEG_MARKER@1@@Z:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], 0FFh
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c5522
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5522
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 018h
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c5522:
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
jne short loc_5c5557
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c5557
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 018h
mov ecx, dword ptr [esi]
mov dword ptr [esp + 4], esi
jmp dword ptr [ecx]
loc_5c5557:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
