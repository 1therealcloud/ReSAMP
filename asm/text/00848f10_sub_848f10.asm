.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8585b8:byte
extern unk_858620:byte
extern unk_8e3ee0:byte
public sub_848f10
.text segment byte public use32 'CODE'
sub_848f10:
fld dword ptr ds:[unk_8585b8]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_8e3ee0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
