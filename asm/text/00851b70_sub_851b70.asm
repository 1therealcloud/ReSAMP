.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86d2cc:byte
extern unk_c16f00:byte
public sub_851b70
.text segment byte public use32 'CODE'
sub_851b70:
fld dword ptr ds:[unk_86d2cc]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c16f00]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
