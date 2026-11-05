.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_867218:byte
extern unk_bc1cf0:byte
public sub_84ff60
.text segment byte public use32 'CODE'
sub_84ff60:
fld dword ptr ds:[unk_867218]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bc1cf0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
