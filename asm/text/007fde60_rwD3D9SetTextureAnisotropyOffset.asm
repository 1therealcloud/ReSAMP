.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9a5e8:byte
public __rwD3D9SetTextureAnisotropyOffset
.text segment byte public use32 'CODE'
__rwD3D9SetTextureAnisotropyOffset:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[unk_c9a5e8], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
