.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c97c44:byte
public _RwD3D9GetStencilClear
.text segment byte public use32 'CODE'
_RwD3D9GetStencilClear:
mov eax, dword ptr ds:[unk_c97c44]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
