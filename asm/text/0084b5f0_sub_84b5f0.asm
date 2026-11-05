.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85a774:byte
extern unk_a9ae70:byte
public sub_84b5f0
.text segment byte public use32 'CODE'
sub_84b5f0:
fld dword ptr ds:[unk_85a774]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_a9ae70]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
