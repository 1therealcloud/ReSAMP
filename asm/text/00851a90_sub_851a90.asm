.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86d2bc:byte
extern unk_c15430:byte
public sub_851a90
.text segment byte public use32 'CODE'
sub_851a90:
fld dword ptr ds:[unk_86d2bc]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c15430]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
