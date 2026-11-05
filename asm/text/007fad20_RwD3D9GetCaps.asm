.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9bf00:byte
public _RwD3D9GetCaps
.text segment byte public use32 'CODE'
_RwD3D9GetCaps:
mov eax, offset unk_c9bf00
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
