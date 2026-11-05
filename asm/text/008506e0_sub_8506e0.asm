.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86bb08:byte
extern unk_c02bb4:byte
public sub_8506e0
.text segment byte public use32 'CODE'
sub_8506e0:
fld dword ptr ds:[unk_86bb08]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c02bb4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
