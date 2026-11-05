.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?noop_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z
.text segment byte public use32 'CODE'
?noop_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z:
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax], 0
ret
db 090h,090h,090h,090h,090h
.text ends
end
