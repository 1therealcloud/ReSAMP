.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86bb24:byte
extern unk_c02c10:byte
public sub_8507a0
.text segment byte public use32 'CODE'
sub_8507a0:
fld dword ptr ds:[unk_86bb24]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c02c10]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
