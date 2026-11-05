.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?start_pass_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
.text segment byte public use32 'CODE'
?start_pass_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 01A0h]
mov edx, dword ptr [eax + 0114h]
mov dword ptr [ecx + 02Ch], edx
mov eax, dword ptr [eax + 060h]
mov dword ptr [ecx + 030h], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
