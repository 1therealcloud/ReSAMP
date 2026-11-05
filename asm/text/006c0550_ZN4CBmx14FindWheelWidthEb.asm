.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858ca8:byte
public _ZN4CBmx14FindWheelWidthEb
.text segment byte public use32 'CODE'
_ZN4CBmx14FindWheelWidthEb:
fld dword ptr ds:[unk_858ca8]
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
