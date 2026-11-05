.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b61378:byte
extern unk_b6137c:byte
public sub_84c680
.text segment byte public use32 'CODE'
sub_84c680:
fld dword ptr ds:[unk_b61378]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b6137c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
