.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b7cd8c:byte
extern unk_b7cd90:byte
public sub_84e940
.text segment byte public use32 'CODE'
sub_84e940:
fld dword ptr ds:[unk_b7cd8c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b7cd90]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
