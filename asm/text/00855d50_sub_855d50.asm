.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872cdc:byte
extern unk_c8aaa0:byte
public sub_855d50
.text segment byte public use32 'CODE'
sub_855d50:
fld dword ptr ds:[unk_872cdc]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c8aaa0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
