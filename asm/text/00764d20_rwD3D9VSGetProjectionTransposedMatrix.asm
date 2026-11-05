.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXMatrixTranspose@8:near
extern __RwD3D9D3D9ProjTransform:byte
public __rwD3D9VSGetProjectionTransposedMatrix
.text segment byte public use32 'CODE'
__rwD3D9VSGetProjectionTransposedMatrix:
mov eax, dword ptr [esp + 4]
push offset __RwD3D9D3D9ProjTransform
push eax
call near ptr _D3DXMatrixTranspose@8
ret
.text ends
end
