.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9VertexTypeSize:byte
public __rpD3D9VertexDeclarationGetSize
.text segment byte public use32 'CODE'
__rpD3D9VertexDeclarationGetSize:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax*4 + _D3D9VertexTypeSize]
ret
db 090h,090h,090h,090h
.text ends
end
