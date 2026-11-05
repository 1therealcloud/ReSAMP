.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b5f88c:byte
extern unk_b5f890:byte
public sub_84c160
.text segment byte public use32 'CODE'
sub_84c160:
fld dword ptr ds:[unk_b5f88c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b5f890]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
