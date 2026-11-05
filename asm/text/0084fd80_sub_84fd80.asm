.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_bb7ca4:byte
extern unk_bb7ca8:byte
public sub_84fd80
.text segment byte public use32 'CODE'
sub_84fd80:
fld dword ptr ds:[unk_bb7ca4]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_bb7ca8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
