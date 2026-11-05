.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86558c:byte
extern unk_ba82c0:byte
public sub_84ee60
.text segment byte public use32 'CODE'
sub_84ee60:
fld dword ptr ds:[unk_86558c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_ba82c0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
