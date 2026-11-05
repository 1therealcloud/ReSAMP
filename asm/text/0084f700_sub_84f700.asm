.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_baf664:byte
extern unk_baf668:byte
public sub_84f700
.text segment byte public use32 'CODE'
sub_84f700:
fld dword ptr ds:[unk_baf664]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_baf668]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
