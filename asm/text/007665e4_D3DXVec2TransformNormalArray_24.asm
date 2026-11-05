.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d7584:byte
public _D3DXVec2TransformNormalArray@24
.text segment byte public use32 'CODE'
_D3DXVec2TransformNormalArray@24:
jmp dword ptr ds:[unk_8d7584]
.text ends
end
