.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872978:byte
extern unk_c785f4:byte
public sub_855010
.text segment byte public use32 'CODE'
sub_855010:
fld dword ptr ds:[unk_872978]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c785f4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
