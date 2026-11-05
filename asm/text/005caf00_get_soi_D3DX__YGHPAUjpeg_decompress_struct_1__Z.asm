.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?get_soi@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5caf35
public loc_5caf42
.text segment byte public use32 'CODE'
?get_soi@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
mov eax, dword ptr [esi]
push ebx
mov dword ptr [eax + 014h], 066h
mov ecx, dword ptr [esi]
push 1
push esi
call dword ptr [ecx + 4]
mov edx, dword ptr [esi + 0194h]
mov al, byte ptr [edx + 0Ch]
xor ebx, ebx
add esp, 8
db 03Ah,0C3h ; cmp al, bl
je short loc_5caf35
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 03Dh
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5caf35:
lea eax, [esi + 0DAh]
mov ecx, 010h
mov dl, 5
loc_5caf42:
mov byte ptr [eax - 010h], bl
mov byte ptr [eax], 1
mov byte ptr [eax + 010h], dl
inc eax
dec ecx
jne short loc_5caf42
mov edx, dword ptr [esi + 0194h]
mov dword ptr [esi + 0FCh], ebx
mov dword ptr [esi + 028h], ebx
mov byte ptr [esi + 010Ah], bl
mov byte ptr [esi + 0100h], bl
mov byte ptr [esi + 0103h], bl
mov byte ptr [esi + 0108h], bl
mov byte ptr [esi + 0109h], bl
mov byte ptr [esi + 0101h], 1
mov byte ptr [esi + 0102h], 1
mov word ptr [esi + 0104h], 1
mov word ptr [esi + 0106h], 1
mov byte ptr [edx + 0Ch], 1
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
