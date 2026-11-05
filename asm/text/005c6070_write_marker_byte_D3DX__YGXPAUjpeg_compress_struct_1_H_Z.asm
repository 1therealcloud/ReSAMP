.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?write_marker_byte@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
public loc_5c60aa
.text segment byte public use32 'CODE'
?write_marker_byte@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:
mov dl, byte ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov byte ptr [ecx], dl
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
inc edx
dec ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
jne short loc_5c60aa
push esi
call dword ptr [eax + 0Ch]
add esp, 4
test al, al
jne short loc_5c60aa
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 018h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c60aa:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
