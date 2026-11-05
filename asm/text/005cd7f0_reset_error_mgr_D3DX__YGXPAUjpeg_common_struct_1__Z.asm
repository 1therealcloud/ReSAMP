.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?reset_error_mgr@D3DX@@YGXPAUjpeg_common_struct@1@@Z
.text segment byte public use32 'CODE'
?reset_error_mgr@D3DX@@YGXPAUjpeg_common_struct@1@@Z:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax]
xor ecx, ecx
mov dword ptr [edx + 06Ch], ecx
mov eax, dword ptr [eax]
mov dword ptr [eax + 014h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
