.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?consume_markers@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
public ?finish_input_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
.text segment byte public use32 'CODE'
?finish_input_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 0190h]
mov dword ptr [ecx], offset ?consume_markers@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
