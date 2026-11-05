.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86d210:byte
extern unk_c0fcc0:byte
public sub_8518f0
.text segment byte public use32 'CODE'
sub_8518f0:
fld dword ptr ds:[unk_86d210]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c0fcc0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
