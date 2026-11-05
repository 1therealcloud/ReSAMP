.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_open_backing_store@D3DX@@YGXPAUjpeg_common_struct@1@PAUbacking_store_struct@1@J@Z
.text segment byte public use32 'CODE'
?jpeg_open_backing_store@D3DX@@YGXPAUjpeg_common_struct@1@PAUbacking_store_struct@1@J@Z:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 014h], 031h
mov edx, dword ptr [eax]
push eax
call dword ptr [edx]
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
