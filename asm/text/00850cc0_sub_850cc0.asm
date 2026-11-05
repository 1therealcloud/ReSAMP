.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86c268:byte
extern unk_c091ec:byte
public sub_850cc0
.text segment byte public use32 'CODE'
sub_850cc0:
fld dword ptr ds:[unk_86c268]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c091ec]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
