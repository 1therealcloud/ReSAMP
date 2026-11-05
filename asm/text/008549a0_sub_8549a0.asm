.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872674:byte
extern unk_c40418:byte
public sub_8549a0
.text segment byte public use32 'CODE'
sub_8549a0:
fld dword ptr ds:[unk_872674]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c40418]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
