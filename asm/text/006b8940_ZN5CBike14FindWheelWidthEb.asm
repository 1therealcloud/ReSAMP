.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858fcc:byte
public _ZN5CBike14FindWheelWidthEb
.text segment byte public use32 'CODE'
_ZN5CBike14FindWheelWidthEb:
fld dword ptr ds:[unk_858fcc]
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
