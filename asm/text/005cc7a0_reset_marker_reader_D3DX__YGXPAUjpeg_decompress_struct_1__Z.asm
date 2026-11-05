.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?reset_marker_reader@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
.text segment byte public use32 'CODE'
?reset_marker_reader@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 0194h]
xor edx, edx
mov dword ptr [ecx + 0C4h], edx
mov dword ptr [ecx + 07Ch], edx
mov dword ptr [ecx + 017Ch], edx
mov byte ptr [eax + 0Ch], dl
mov byte ptr [eax + 0Dh], dl
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 0A0h], edx
ret
db 090h,090h,090h,090h,090h
.text ends
end
