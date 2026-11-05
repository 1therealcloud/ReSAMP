.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d74f4:byte
public _D3DXQuaternionRotationYawPitchRoll@16
.text segment byte public use32 'CODE'
_D3DXQuaternionRotationYawPitchRoll@16:
jmp dword ptr ds:[unk_8d74f4]
.text ends
end
