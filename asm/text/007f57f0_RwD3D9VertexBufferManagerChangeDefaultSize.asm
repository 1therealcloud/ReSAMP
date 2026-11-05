.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _DefaultVBSize:byte
public _RwD3D9VertexBufferManagerChangeDefaultSize
.text segment byte public use32 'CODE'
_RwD3D9VertexBufferManagerChangeDefaultSize:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_DefaultVBSize], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
