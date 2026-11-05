.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c84:byte
public _ZN8CVehicle14FindWheelWidthEb
.text segment byte public use32 'CODE'
_ZN8CVehicle14FindWheelWidthEb:
fld dword ptr ds:[unk_858c84]
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
