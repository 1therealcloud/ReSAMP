.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_destroy@D3DX@@YGXPAUjpeg_common_struct@1@@Z
public loc_5c6ba6
.text segment byte public use32 'CODE'
?jpeg_destroy@D3DX@@YGXPAUjpeg_common_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push edi
xor edi, edi
cmp eax, edi
je short loc_5c6ba6
push esi
call dword ptr [eax + 028h]
add esp, 4
loc_5c6ba6:
mov dword ptr [esi + 4], edi
mov dword ptr [esi + 014h], edi
pop edi
pop esi
ret
db 090h
.text ends
end
