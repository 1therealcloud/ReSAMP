.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9a4e8:byte
public __rwD3D9RenderStateIsVertexAlphaEnable
.text segment byte public use32 'CODE'
__rwD3D9RenderStateIsVertexAlphaEnable:
mov eax, dword ptr ds:[unk_c9a4e8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
