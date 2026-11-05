.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_871648:byte
extern unk_c1c878:byte
public sub_8537c0
.text segment byte public use32 'CODE'
sub_8537c0:
fld dword ptr ds:[unk_871648]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1c878]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
