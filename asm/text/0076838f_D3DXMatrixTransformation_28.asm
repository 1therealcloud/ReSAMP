.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d752c:byte
public _D3DXMatrixTransformation@28
.text segment byte public use32 'CODE'
_D3DXMatrixTransformation@28:
jmp dword ptr ds:[unk_8d752c]
.text ends
end
