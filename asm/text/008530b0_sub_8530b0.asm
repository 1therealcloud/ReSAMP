.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870e08:byte
extern unk_c197b0:byte
public sub_8530b0
.text segment byte public use32 'CODE'
sub_8530b0:
fld dword ptr ds:[unk_870e08]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c197b0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
