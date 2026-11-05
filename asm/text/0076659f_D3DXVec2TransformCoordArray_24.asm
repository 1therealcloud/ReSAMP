.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d7580:byte
public _D3DXVec2TransformCoordArray@24
.text segment byte public use32 'CODE'
_D3DXVec2TransformCoordArray@24:
jmp dword ptr ds:[unk_8d7580]
.text ends
end
