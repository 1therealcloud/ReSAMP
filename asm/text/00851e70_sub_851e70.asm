.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86d4f8:byte
extern unk_c170b8:byte
public sub_851e70
.text segment byte public use32 'CODE'
sub_851e70:
fld dword ptr ds:[unk_86d4f8]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c170b8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
