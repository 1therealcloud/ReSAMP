.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d74d4:byte
public _D3DXVec2Hermite@24
.text segment byte public use32 'CODE'
_D3DXVec2Hermite@24:
jmp dword ptr ds:[unk_8d74d4]
.text ends
end
