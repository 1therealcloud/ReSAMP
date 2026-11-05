.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86cf08:byte
extern unk_c0b1d0:byte
public sub_8515c0
.text segment byte public use32 'CODE'
sub_8515c0:
fld dword ptr ds:[unk_86cf08]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c0b1d0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
