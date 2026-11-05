.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_message@D3DX@@YGXPAUjpeg_common_struct@1@H@Z:near
extern ?error_exit@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
extern ?format_message@D3DX@@YGXPAUjpeg_common_struct@1@PAD@Z:near
extern ?output_message@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
extern ?reset_error_mgr@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
extern unk_86b7c8:byte
public _Z14jpeg_std_errorP14jpeg_error_mgr
.text segment byte public use32 'CODE'
_Z14jpeg_std_errorP14jpeg_error_mgr:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
mov dword ptr [eax], offset ?error_exit@D3DX@@YGXPAUjpeg_common_struct@1@@Z
mov dword ptr [eax + 4], offset ?emit_message@D3DX@@YGXPAUjpeg_common_struct@1@H@Z
mov dword ptr [eax + 8], offset ?output_message@D3DX@@YGXPAUjpeg_common_struct@1@@Z
mov dword ptr [eax + 0Ch], offset ?format_message@D3DX@@YGXPAUjpeg_common_struct@1@PAD@Z
mov dword ptr [eax + 010h], offset ?reset_error_mgr@D3DX@@YGXPAUjpeg_common_struct@1@@Z
mov dword ptr [eax + 068h], ecx
mov dword ptr [eax + 06Ch], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 070h], offset unk_86b7c8
mov dword ptr [eax + 074h], 1
mov dword ptr [eax + 078h], ecx
mov dword ptr [eax + 07Ch], ecx
mov dword ptr [eax + 080h], ecx
ret
db 090h,090h,090h,090h
.text ends
end
