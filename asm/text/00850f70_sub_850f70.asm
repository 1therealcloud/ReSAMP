.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86c644:byte
extern unk_c0987c:byte
public sub_850f70
.text segment byte public use32 'CODE'
sub_850f70:
fld dword ptr ds:[unk_86c644]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c0987c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
