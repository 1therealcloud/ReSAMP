.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d759c:byte
public _D3DXVec3UnprojectArray@36
.text segment byte public use32 'CODE'
_D3DXVec3UnprojectArray@36:
jmp dword ptr ds:[unk_8d759c]
.text ends
end
