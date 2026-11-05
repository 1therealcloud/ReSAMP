.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_write_m_byte@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
.text segment byte public use32 'CODE'
?jpeg_write_m_byte@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 014Ch]
mov dword ptr [esp + 4], eax
jmp dword ptr [ecx + 018h]
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
